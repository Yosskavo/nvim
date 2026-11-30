local M = {}
local standards = {
  c = { c89 = true, c99 = true, c11 = true, c17 = true, c23 = true },
  cpp = { ["c++98"] = true, ["c++11"] = true, ["c++14"] = true, ["c++17"] = true,
    ["c++20"] = true, ["c++23"] = true, ["c++26"] = true },
}
function M.validate(data)
  local result = {}
  if type(data) ~= "table" then return result end
  for _, key in ipairs({ "auto_root", "autosave", "mode42" }) do
    if type(data[key]) == "boolean" then result[key] = data[key] end
  end
  if type(data.c_standard) == "string" and standards.c[data.c_standard] then
    result.c_standard = data.c_standard
  end
  if result.mode42 then
    result.cpp_standard = "c++98"
  elseif type(data.cpp_standard) == "string" and standards.cpp[data.cpp_standard] then
    result.cpp_standard = data.cpp_standard
  end
  if data.nasm_format == "elf64" or data.nasm_format == "elf32" then result.nasm_format = data.nasm_format end
  return result
end

function M.raw(root)
  local path = root .. "/.inverted.json"
  local stat = (vim.uv or vim.loop).fs_stat(path)
  if not stat then return {} end
  if stat.type ~= "file" or stat.size > 65536 then return nil, "Invalid or oversized " .. path end
  local ok, data = pcall(function()
    return vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
  end)
  if not ok or type(data) ~= "table" or (next(data) ~= nil and vim.islist(data)) then
    return nil, "Invalid " .. path
  end
  return data
end

function M.at(root)
  local data, err = M.raw(root)
  return M.validate(data), err
end

function M.read(buf)
  buf = buf or 0
  local file = vim.api.nvim_buf_get_name(buf)
  if file == "" or vim.bo[buf].buftype ~= "" then return {} end
  return M.at(require("core.project").root(buf))
end
return M
