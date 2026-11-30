local uv = vim.uv or vim.loop
local count, failures = 0, {}
local function walk(dir)
  for name, kind in vim.fs.dir(dir) do
    local path = dir .. "/" .. name
    if kind == "directory" then walk(path)
    elseif kind == "file" and name:match("%.lua$") then
      count = count + 1
      local fn, err = loadfile(path)
      if not fn then failures[#failures + 1] = path .. ": " .. tostring(err) end
    end
  end
end
for _, dir in ipairs({ "lua", "tests", "scripts" }) do if uv.fs_stat(dir) then walk(dir) end end
local init, err = loadfile("init.lua")
if not init then failures[#failures + 1] = tostring(err) end
for _, message in ipairs(failures) do io.stderr:write(message .. "\n") end
assert(#failures == 0, "Lua syntax check failed")
print("Parsed " .. (count + 1) .. " Lua files")
