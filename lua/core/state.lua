local M = {}
local dir = vim.fn.stdpath("data")
local path = dir .. "/persistent_toggles.json"
local uv = vim.uv or vim.loop

function M.load()
  local ok, lines = pcall(vim.fn.readfile, path)
  if not ok then return {} end
  local decoded, data = pcall(vim.json.decode, table.concat(lines, "\n"))
  if not decoded or type(data) ~= "table" then return {} end
  return data
end

function M.save(data)
  local tmp = path .. "." .. uv.os_getpid() .. "." .. tostring(uv.hrtime()) .. ".tmp"
  local ok, err = pcall(function()
    vim.fn.mkdir(dir, "p")
    assert(vim.fn.writefile({ vim.json.encode(data) }, tmp) == 0, "write failed")
    local renamed, reason = uv.fs_rename(tmp, path)
    assert(renamed, reason)
  end)
  if not ok then
    pcall(uv.fs_unlink, tmp)
    vim.notify("Cannot save preferences: " .. tostring(err), vim.log.levels.ERROR)
  end
  return ok
end

function M.get(key, default)
  local value = M.load()[key]
  if value == nil or (default ~= nil and type(value) ~= type(default)) then return default end
  return value
end

function M.set(key, value)
  local data = M.load()
  data[key] = value
  return M.save(data)
end

function M.toggle(key, default)
  local current = M.get(key, default)
  if M.set(key, not current) then return not current end
  return current
end

return M
