local M = {}

function M.load(namespace)
  local path = vim.fn.stdpath("config") .. "/lua/" .. namespace:gsub("%.", "/")
  local loaded, errors = {}, {}
  local names = {}

  local ok, err = pcall(function()
    for name, kind in vim.fs.dir(path) do
      if kind == "file" and name:match("^[%w_%-]+%.lua$") then
        names[#names + 1] = namespace .. "." .. name:sub(1, -5)
      end
    end
  end)

  if ok then
    table.sort(names)
    for _, module in ipairs(names) do
      local success, reason = pcall(require, module)
      if success then
        loaded[#loaded + 1] = module
      else
        errors[#errors + 1] = module .. ": " .. tostring(reason)
      end
    end
  else
    errors[#errors + 1] = path .. ": " .. tostring(err)
  end

  if #errors > 0 then
    local startup = package.loaded["core.startup"]
    if startup then for _, message in ipairs(errors) do startup.record(namespace, message) end end
    vim.schedule(function()
      vim.notify(table.concat(errors, "\n"), vim.log.levels.ERROR, { title = "Inverted module loader" })
    end)
  end
  return loaded, errors
end

return M
