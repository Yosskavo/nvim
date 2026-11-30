local M = {}
local standards = {
  c = { c89 = true, c99 = true, c11 = true, c17 = true, c23 = true },
  cpp = { ["c++98"] = true, ["c++11"] = true, ["c++14"] = true, ["c++17"] = true, ["c++20"] = true, ["c++23"] = true, ["c++26"] = true },
}
function M.read(buf)
  local file = vim.api.nvim_buf_get_name(buf or 0)
  if file == "" or vim.bo[buf or 0].buftype ~= "" then return {} end
  local root = vim.fs.root(file, { ".inverted.json" })
  if not root then return {} end
  local path = root .. "/.inverted.json"
  local stat = (vim.uv or vim.loop).fs_stat(path)
  if not stat or stat.size > 65536 then return {} end
  local ok, data = pcall(function()
    return vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
  end)
  if not ok or type(data) ~= "table" then return {}, "Invalid " .. path end
  local result = {}
  result.mode42 = data.mode42 == true
  if result.mode42 then result.cpp_standard = "c++98" end
  if type(data.c_standard) == "string" and standards.c[data.c_standard] then result.c_standard = data.c_standard end
  if not result.mode42 and type(data.cpp_standard) == "string" and standards.cpp[data.cpp_standard] then result.cpp_standard = data.cpp_standard end
  if data.nasm_format == "elf64" or data.nasm_format == "elf32" then result.nasm_format = data.nasm_format end
  return result
end
return M
