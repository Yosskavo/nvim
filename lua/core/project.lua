local M = {}
M.markers = { ".inverted.json", ".git", "go.mod", "go.work", "pyproject.toml", "build.zig", "ols.json", "CMakeLists.txt", "Makefile", "package.json", ".luarc.json" }
function M.root(buf)
  buf = buf or 0
  local name = vim.api.nvim_buf_get_name(buf)
  if name == "" or vim.bo[buf].buftype ~= "" then return vim.fn.getcwd() end
  return vim.fs.root(name, M.markers) or vim.fs.dirname(name) or vim.fn.getcwd()
end
function M.settings(root)
  local data, err = require("core.project_settings").at(root)
  return vim.tbl_extend("force", { auto_root = true, autosave = true, cpp_standard = "c++20", c_standard = "c17" }, data), err
end
return M
