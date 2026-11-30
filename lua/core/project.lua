local M = {}
M.markers = { ".inverted.json", ".git", "go.mod", "go.work", "pyproject.toml", "build.zig", "ols.json", "CMakeLists.txt", "Makefile", "package.json", ".luarc.json" }
function M.root(buf)
  buf = buf or 0
  local name = vim.api.nvim_buf_get_name(buf)
  if name == "" or vim.bo[buf].buftype ~= "" then return vim.fn.getcwd() end
  return vim.fs.root(name, M.markers) or vim.fs.dirname(name) or vim.fn.getcwd()
end
local defaults = { auto_root = true, autosave = true, cpp_standard = "c++20", c_standard = "c17" }
function M.settings(root)
  local result = vim.deepcopy(defaults)
  local path = root .. "/.inverted.json"
  if vim.fn.filereadable(path) ~= 1 then return result end
  local ok, data = pcall(function() return vim.json.decode(table.concat(vim.fn.readfile(path), "\n")) end)
  if not ok or type(data) ~= "table" then return result end
  for key, value in pairs(defaults) do
    if type(data[key]) == type(value) then result[key] = data[key] end
  end
  if not result.cpp_standard:match("^c%+%+%d+$") then result.cpp_standard = defaults.cpp_standard end
  if not result.c_standard:match("^c%d+$") then result.c_standard = defaults.c_standard end
  return result
end
return M
