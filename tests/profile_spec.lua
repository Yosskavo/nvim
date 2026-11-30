local p = dofile("lua/core/profile.lua")
local function yes() return true end
local function no() return false end
local function exists(path) return path == "/project/Makefile" or path == "/project/CMakeLists.txt" end
assert(#p.builds("/project", exists, yes) == 2)
assert(#p.builds("/project", exists, no) == 0)
assert(#p.builds("/project", no, yes) == 0)
assert(#p.tools("c", true) == #p.tools("c", false) + 2)
assert(#p.tools("cpp", true) == #p.tools("cpp", false))
assert(#p.tools("unknown", false) == 0)
for _, task in ipairs(p.builds("/project with spaces", yes, yes)) do
  assert(task.cwd == "/project with spaces" and type(task.cmd) == "table")
end
print("7 profile checks passed")
