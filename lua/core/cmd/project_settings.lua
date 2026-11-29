vim.api.nvim_create_user_command("ProjectSettings", function()
  local path = vim.fs.root(0, { ".inverted.json", ".git", "Makefile", "go.mod", "build.zig", "pyproject.toml" }) or vim.fn.getcwd()
  vim.cmd.edit(vim.fn.fnameescape(path .. "/.inverted.json"))
end, { desc = "Edit declarative project language settings" })
