local function warn(msg) vim.notify(msg, vim.log.levels.WARN) end

local groups = {
  ["C / C++ / Assembly"] = { "clangd", "clang-format", "codelldb", "asm-lsp" },
  ["Go"] = { "gopls", "goimports", "delve" },
  ["Python"] = { "pyright", "ruff", "debugpy" },
  ["Lua"] = { "lua-language-server", "stylua" },
  ["Zig (match compiler version)"] = { "zls" },
  ["Odin (match compiler version)"] = { "ols" },
}

vim.api.nvim_create_user_command("DevTools", function()
  local names = vim.tbl_keys(groups)
  table.sort(names)
  vim.ui.select(names, { prompt = "Install development tools for:" }, function(choice)
    if not choice then return end
    local packages = groups[choice]
    vim.ui.select({ "Install", "Cancel" }, { prompt = table.concat(packages, ", ") }, function(action)
      if action ~= "Install" then return end
      vim.cmd({ cmd = "MasonInstall", args = packages })
    end)
  end)
end, { desc = "Install language-specific tools using Mason" })

vim.api.nvim_create_user_command("Disassemble", function(opts)
  local file = opts.args
  if file == "" then
    warn("Usage: :Disassemble path/to/compiled-executable")
    return
  end
  file = vim.fn.fnamemodify(file, ":p")
  if vim.fn.filereadable(file) ~= 1 then warn("Binary is not readable"); return end
  local stat = (vim.uv or vim.loop).fs_stat(file)
  if not stat or stat.type ~= "file" or stat.size > 20 * 1024 * 1024 then
    warn("Disassembly requires a regular file up to 20 MiB"); return
  end
  local exe = vim.fn.executable("llvm-objdump") == 1 and "llvm-objdump" or "objdump"
  if vim.fn.executable(exe) ~= 1 then warn("Install llvm-objdump or objdump"); return end
  vim.system({ exe, "-d", "--", file }, { text = true, timeout = 15000 }, function(result)
    vim.schedule(function()
      if result.code ~= 0 then warn(result.stderr or "Disassembly failed"); return end
      local buf = vim.api.nvim_create_buf(false, true)
      vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(result.stdout or "", "\n", { plain = true }))
      vim.bo[buf].filetype = "asm"
      vim.bo[buf].modifiable = false
      vim.bo[buf].bufhidden = "wipe"
      vim.cmd("botright split")
      vim.api.nvim_win_set_buf(0, buf)
      vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf })
    end)
  end)
end, { nargs = 1, complete = "file", desc = "Inspect compiled machine code without running it" })

vim.api.nvim_create_user_command("InvertedHealth", function()
  local tools = { "git", "rg", "fd", "cc", "c++", "clangd", "cmake", "make", "go", "gopls",
    "dlv", "python3", "pyright-langserver", "debugpy-adapter", "lua", "lua-language-server",
    "zig", "zls", "odin", "ols", "nasm", "asm-lsp", "lldb-dap", "codelldb", "tree-sitter",
    "magick", "objdump", "opencode" }
  local lines = { "INVERTED / DEVELOPMENT HEALTH", "", "Neovim: " .. tostring(vim.version()), "" }
  for _, tool in ipairs(tools) do
    local path = vim.fn.exepath(tool)
    lines[#lines + 1] = string.format("%-22s %s", tool, path ~= "" and ("OK  " .. path) or "Not installed (optional)")
  end
  lines[#lines + 1] = ""
  lines[#lines + 1] = "More: :checkhealth | :Mason | :ConformInfo | :messages"
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].modifiable = false
  vim.cmd("botright split")
  vim.api.nvim_win_set_buf(0, buf)
  vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf })
end, { desc = "Show development tool health dashboard" })

vim.api.nvim_create_user_command("InvertedProfile", function()
  vim.cmd("Lazy profile")
end, { desc = "Show plugin startup profile" })
