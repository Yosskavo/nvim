local state = {}
vim = {
  api = { nvim_buf_get_name = function() return state.file or "/project/main.cpp" end },
  bo = setmetatable({}, { __index = function() return { buftype = state.buftype or "" } end }),
  fs = { root = function() return state.no_root and nil or "/project" end },
  uv = { fs_stat = function() return state.no_file and nil or { size = state.size or 200 } end },
  fn = { readfile = function() if state.unreadable then error("unreadable") end; return { "mock-json" } end },
  json = { decode = function() if state.invalid then error("invalid") end; return state.data end },
}
-- Return nil explicitly for missing roots/files (Lua and/or cannot express nil).
vim.fs.root = function() if not state.no_root then return "/project" end end
vim.uv.fs_stat = function() if not state.no_file then return { size = state.size or 200 } end end
local settings = dofile("lua/core/project_settings.lua")
local n = 0
local function test(name, input, check)
  state = input
  local data, err = settings.read(0)
  check(data, err)
  n = n + 1
  print("PASS " .. name)
end
local function empty(data) assert(next(data) == nil) end
test("valid preferences", { data = { c_standard = "c17", cpp_standard = "c++23", nasm_format = "elf64" } }, function(d)
  assert(d.c_standard == "c17" and d.cpp_standard == "c++23" and d.nasm_format == "elf64")
end)
test("unknown or unsafe values ignored", { data = { c_standard = "--bad", cpp_standard = {}, nasm_format = "win64", command = "anything" } }, empty)
test("malformed JSON", { invalid = true }, function(d,e) empty(d); assert(e) end)
test("missing root", { no_root = true }, empty)
test("missing file", { no_file = true }, empty)
test("oversized file", { size = 65537 }, empty)
test("special buffer", { buftype = "terminal" }, empty)
test("unreadable file", { unreadable = true }, function(d,e) empty(d); assert(e) end)
test("wrong JSON type", { data = "text" }, function(d,e) empty(d); assert(e) end)
print(n .. " tests passed")
