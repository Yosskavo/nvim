local project = require("core.project")
local profile = require("core.profile")
local function open(lines)
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = "wipe"
  vim.cmd("botright split")
  vim.api.nvim_win_set_buf(0, buf)
  vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf })
end
vim.api.nvim_create_user_command("ProjectOverview", function()
  local root, ft = project.root(), vim.bo.filetype
  local settings = require("core.project_settings").read(0)
  local lines = { "Project overview", "", "Root: " .. root, "Language: " .. ft,
    "Profile: " .. (settings.mode42 and "42" or "standard"), "", "Tools (missing may be optional):" }
  for _, bin in ipairs(profile.tools(ft, settings.mode42)) do
    lines[#lines + 1] = (vim.fn.executable(bin) == 1 and "[ok] " or "[--] ") .. bin
  end
  lines[#lines + 1] = ""
  lines[#lines + 1] = "Language servers:"
  for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do lines[#lines + 1] = "- " .. c.name end
  lines[#lines + 1] = "Diagnostics in current buffer: " .. #vim.diagnostic.get(0)
  lines[#lines + 1] = ""
  lines[#lines + 1] = "Available build tasks:"
  for _, task in ipairs(profile.builds(root, function(p) return vim.fn.filereadable(p) == 1 end,
    function(bin) return vim.fn.executable(bin) == 1 end)) do lines[#lines + 1] = "- " .. task.name end
  open(lines)
end, { desc = "Inspect current project and available tools" })
vim.api.nvim_create_user_command("ProjectBuild", function()
  local root = project.root()
  local tasks = profile.builds(root, function(p) return vim.fn.filereadable(p) == 1 end,
    function(bin) return vim.fn.executable(bin) == 1 end)
  if #tasks == 0 then vim.notify("No supported build task detected. Use :OverseerRunCmd.", vim.log.levels.WARN); return end
  vim.ui.select(tasks, { prompt = "Run project task", format_item = function(t) return t.name end }, function(task)
    if not task then return end
    local overseer = require("overseer")
    local job = overseer.new_task({ name = task.name, cmd = task.cmd, cwd = task.cwd, components = { "default" } })
    job:start()
    overseer.open()
  end)
end, { desc = "Choose detected project build or test task" })
vim.api.nvim_create_user_command("Mode42", function(opts)
  local root = project.root()
  local path = root .. "/.inverted.json"
  local settings = require("core.project_settings")
  local data, reason = settings.raw(root)
  if not data then vim.notify(reason, vim.log.levels.ERROR); return end
  local enabled = opts.args == "on" or (opts.args == "" and data.mode42 ~= true)
  if opts.args ~= "" and opts.args ~= "on" and opts.args ~= "off" then
    vim.notify("Usage: :Mode42 [on|off]", vim.log.levels.WARN); return
  end
  local existing = vim.fn.bufnr(path)
  if existing > 0 and vim.bo[existing].modified then
    vim.notify("Save or close modified project settings first", vim.log.levels.WARN); return
  end
  vim.ui.select({ "Apply", "Cancel" }, { prompt = "Set 42 mode " .. (enabled and "on" or "off") .. " for " .. root }, function(choice)
    if choice ~= "Apply" then return end
    local latest, read_error = settings.raw(root)
    if not latest then vim.notify(read_error, vim.log.levels.ERROR); return end
    local open_buf = vim.fn.bufnr(path)
    if open_buf > 0 and vim.bo[open_buf].modified then
      vim.notify("Project settings have unsaved changes; update cancelled", vim.log.levels.WARN); return
    end
    data = latest
    data.mode42 = enabled
    local tmp = path .. "." .. tostring((vim.uv or vim.loop).hrtime()) .. ".tmp"
    local ok, err = pcall(function()
      assert(vim.fn.writefile({ vim.json.encode(data) }, tmp) == 0, "write failed")
      assert((vim.uv or vim.loop).fs_rename(tmp, path))
    end)
    if not ok then pcall(vim.fn.delete, tmp); vim.notify(tostring(err), vim.log.levels.ERROR); return end
    vim.notify("42 profile " .. (enabled and "enabled" or "disabled"))
  end)
end, { nargs = "?", complete = function() return { "on", "off" } end, desc = "Toggle project-local 42 profile" })
