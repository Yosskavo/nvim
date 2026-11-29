local function make_qf_float(title_text)
    local qf_winid = vim.fn.getqflist({ winid = 0 }).winid
    if qf_winid > 0 then
        vim.cmd("cclose")
        return
    end

    vim.cmd("copen")
    local win = vim.api.nvim_get_current_win()
    local buf = vim.api.nvim_get_current_buf()

    -- Calculate dimensions
    local width = math.ceil(vim.o.columns * 0.8)
    local height = math.ceil(vim.o.lines * 0.6)
    local row = math.ceil((vim.o.lines - height) / 2) - 1
    local col = math.ceil((vim.o.columns - width) / 2)

    vim.api.nvim_win_set_config(win, {
        relative = "editor",
        row = row,
        col = col,
        width = width,
        height = height,
        border = "rounded",
        style = "minimal",
        title = title_text or " Errors ",
        title_pos = "center",
    })

    -- Focus the window
    vim.api.nvim_set_current_win(win)

    -- Styling
    vim.wo[win].winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder"

    -- Buffer-local Keymaps
    local opts = { buffer = buf, silent = true, nowait = true }

    -- Close window
    vim.keymap.set("n", "q", "<cmd>cclose<CR>", opts)
    vim.keymap.set("n", "<Esc>", "<cmd>cclose<CR>", opts)

    -- Jump to error under cursor and close float
    vim.keymap.set("n", "<CR>", "<CR><cmd>cclose<CR>zz", opts)

    -- NEW: Navigation with n and N (or p) inside the float
    -- This jumps to the next/prev error and keeps the cursor in the float
-- Capture the float window ID to return to it
    local float_win = vim.api.nvim_get_current_win()

    -- Navigation with n and N inside the float
    vim.keymap.set("n", "n", function()
        -- 1. Try to move to the next error
        local ok = pcall(vim.cmd, "cnext")
        if ok then
            -- 2. Center the screen in the code buffer
            vim.cmd("normal! zz")
            -- 3. Jump back to the floating window
            vim.api.nvim_set_current_win(float_win)
        else
            print("Reached end of error list")
        end
    end, opts)

    vim.keymap.set("n", "N", function()
        -- 1. Try to move to the previous error
        local ok = pcall(vim.cmd, "cprev")
        if ok then
            -- 2. Center the screen
            vim.cmd("normal! zz")
            -- 3. Jump back to the floating window
            vim.api.nvim_set_current_win(float_win)
        else
            print("Reached start of error list")
        end
    end, opts)

end
-- --- KEYMAPS ---

-- 1. Unified Check Keymap
-- --- UI Helper ---


local function check_and_run(only_check)
    local ext = vim.fn.expand("%:e")
    local file = vim.fn.expand("%:p")
    if file == "" or vim.bo.buftype ~= "" then
        vim.notify("Open a source file first", vim.log.levels.WARN)
        return
    end
    local saved, err = pcall(vim.cmd, "silent update")
    if not saved then vim.notify(tostring(err), vim.log.levels.ERROR); return end
    local cwd = vim.fs.dirname(file)
    local python = vim.fn.executable("python3") == 1 and "python3" or "python"
    local lua = vim.fn.executable("luajit") == 1 and "luajit" or "lua"
    local project, project_error = require("core.project_settings").read(0)
    if project_error then vim.notify(project_error, vim.log.levels.WARN) end
    local project = require("core.project_settings").read(0)
    local plan, reason = require("core.lang.runner").plan(ext, file, cwd, {
        filetype = vim.bo.filetype,
        temp = vim.fn.tempname(),
        go_project = vim.fs.root(file, { "go.mod", "go.work" }) ~= nil,
        python = python,
        lua = lua,
        lua_checker = vim.fn.executable("luac") == 1 and "luac" or "luajit",
        cpp_standard = project.cpp_standard or vim.g.inverted_cpp_standard,
        c_standard = project.c_standard or vim.g.inverted_c_standard,
        cpp_compiler = vim.g.inverted_cpp_compiler,
        c_compiler = vim.g.inverted_c_compiler,
        nasm_format = project.nasm_format or vim.g.inverted_nasm_format,
    })
    if not plan then vim.notify(reason, vim.log.levels.WARN); return end
    if vim.fn.executable(plan.check[1]) ~= 1 then
        vim.notify(plan.check[1] .. " is not installed", vim.log.levels.WARN)
        return
    end
    local started, launch_err = pcall(vim.system, plan.check, { text = true, cwd = plan.cwd }, function(obj)
        vim.schedule(function()
            if obj.code ~= 0 then
                local output = (obj.stdout or "") .. "\n" .. (obj.stderr or "")
                vim.fn.setqflist({}, "r", { title = plan.title, lines = vim.split(output, "\n", { trimempty = true }) })
                vim.cmd("cclose")
                if vim.o.columns > 24 and vim.o.lines > 10 then
                    make_qf_float(plan.title)
                else
                    vim.cmd("copen")
                end
                return
            end
            vim.cmd("cclose")
            if only_check or not plan.run then
                vim.notify(plan.title .. ": check passed", vim.log.levels.INFO)
                return
            end
            if vim.fn.executable(plan.run[1]) ~= 1 then
                vim.notify(plan.run[1] .. " is not installed", vim.log.levels.WARN)
                return
            end
            vim.cmd("botright new")
            local ok, job = pcall(vim.fn.jobstart, plan.run, { term = true, cwd = plan.cwd })
            if not ok or job <= 0 then vim.notify("Unable to start runner: " .. tostring(job), vim.log.levels.ERROR) end
        end)
    end)
    if not started then vim.notify(tostring(launch_err), vim.log.levels.ERROR) end
end

vim.api.nvim_create_user_command("LanguageCheck", function() check_and_run(true) end, { desc = "Check current source" })
vim.api.nvim_create_user_command("LanguageRun", function() check_and_run(false) end, { desc = "Check and run current source" })
vim.keymap.set("n", "<localleader>sc", "<cmd>LanguageRun<CR>", { desc = "Check syntax and run" })
vim.keymap.set("n", "<localleader>e", function() make_qf_float(" Errors ") end, { desc = "Errors buffer" })
