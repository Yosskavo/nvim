local tools = {
  { "Core", { "git", "rg", "fd", "tree-sitter", "curl", "tar" } },
  { "C/C++", { "cc", "c++", "clangd", "clang-format", "cmake", "make", "lldb-dap", "valgrind" } },
  { "Go", { "go", "gopls", "dlv", "gofmt" } },
  { "Python", { "python3", "pyright-langserver", "ruff", "debugpy-adapter" } },
  { "Lua", { "lua", "luac", "lua-language-server", "stylua" } },
  { "Zig/Odin/Assembly", { "zig", "zls", "odin", "ols", "nasm", "asm-lsp", "objdump" } },
  { "Media/AI", { "magick", "convert", "gs", "xclip", "wl-paste", "opencode", "codex", "claude", "gemini" } },
}
vim.api.nvim_create_user_command("InvertedHealth", function()
  local lines = { "# Inverted-Nvim health", "", "Neovim: " .. tostring(vim.version()), "Config: " .. vim.fn.stdpath("config"), "" }
  for _, group in ipairs(tools) do
    lines[#lines + 1] = "## " .. group[1]
    for _, bin in ipairs(group[2]) do
      local path = vim.fn.exepath(bin)
      lines[#lines + 1] = string.format("- [%s] %s%s", path ~= "" and "x" or " ", bin, path ~= "" and (" — " .. path) or " (not found; may be optional)")
    end
    lines[#lines + 1] = ""
  end
  lines[#lines + 1] = "Run :checkhealth for detailed plugin checks; :Mason for installable tools."
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].filetype = "markdown"
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = "wipe"
  vim.cmd("botright split")
  vim.api.nvim_win_set_buf(0, buf)
  vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf })
end, {})
vim.api.nvim_create_user_command("InvertedProfile", function() vim.cmd("Lazy profile") end, {})
vim.api.nvim_create_user_command("InvertedTools", function() vim.cmd("Mason") end, {})
