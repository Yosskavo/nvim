local entries, calls, notices = {}, {}, {}
local scan_error = false
local scan_path
vim = {
  fn = { stdpath = function(kind) assert(kind == "config"); return "/test/config" end },
  fs = { dir = function(path)
    scan_path = path
    if scan_error then error("cannot read folder") end
    local i = 0
    return function()
      i = i + 1
      if entries[i] then return entries[i][1], entries[i][2] end
    end
  end },
  schedule = function(fn) fn() end,
  notify = function(msg) notices[#notices + 1] = msg end,
  log = { levels = { ERROR = 4 } },
}
local loader = dofile("lua/core/loader.lua")
local function register(name, fail)
  package.loaded[name] = nil
  package.preload[name] = function()
    calls[#calls + 1] = name
    if fail then error("broken module") end
    return true
  end
end
local function eq(actual, expected) assert(actual == expected, tostring(actual) .. " ~= " .. tostring(expected)) end
local function reset()
  entries, calls, notices = {}, {}, {}
  scan_error = false
end
local count = 0
local function test(name, fn)
  reset(); fn(); count = count + 1; print("PASS " .. name)
end
test("alphabetical order and file filtering", function()
  register("core.key.zeta"); register("core.key.alpha"); register("core.key.new_file")
  entries = {{"zeta.lua", "file"}, {"README.md", "file"}, {"alpha.lua", "file"},
    {"new_file.lua", "file"}, {"sub.lua", "directory"}, {".hidden.lua", "file"}}
  local loaded, errors = loader.load("core.key")
  eq(scan_path, "/test/config/lua/core/key")
  eq(table.concat(calls, ","), "core.key.alpha,core.key.new_file,core.key.zeta")
  eq(#loaded, 3); eq(#errors, 0)
end)
test("new command automatically discovered", function()
  register("core.cmd.example")
  entries = {{"example.lua", "file"}}
  eq(#loader.load("core.cmd"), 1); eq(calls[1], "core.cmd.example")
end)
test("require cache prevents duplicate execution", function()
  register("core.cmd.once")
  entries = {{"once.lua", "file"}}
  loader.load("core.cmd"); loader.load("core.cmd"); eq(#calls, 1)
end)
test("broken module does not stop remaining modules", function()
  register("core.key.bad", true); register("core.key.good")
  entries = {{"bad.lua", "file"}, {"good.lua", "file"}}
  local loaded, errors = loader.load("core.key")
  eq(#loaded, 1); eq(loaded[1], "core.key.good"); eq(#errors, 1); eq(#notices, 1)
  assert(notices[1]:find("core.key.bad", 1, true))
end)
test("missing directory reports an error", function()
  scan_error = true
  local loaded, errors = loader.load("core.cmd")
  eq(#loaded, 0); eq(#errors, 1); eq(#notices, 1)
end)
test("empty directory is harmless", function()
  local loaded, errors = loader.load("core.cmd")
  eq(#loaded, 0); eq(#errors, 0); eq(#notices, 0)
end)
print(count .. " tests passed")
