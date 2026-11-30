local state = {}
vim = {
  api = { nvim_buf_get_name = function() return state.file or "/project/main.cpp" end },
  bo = setmetatable({}, { __index = function() return { buftype = state.buftype or "" } end }),
  uv = { fs_stat = function()
    if not state.no_file then return { size = state.size or 200, type = state.kind or "file" } end
  end },
  fn = { readfile = function() if state.unreadable then error("unreadable") end; return { "mock-json" } end },
  json = { decode = function() if state.invalid then error("invalid") end; return state.data end },
  islist = function(t) return #t > 0 end,
}
package.loaded["core.project"] = { root = function() return "/project" end }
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
test("unnamed buffer", { file = "" }, empty)
test("missing file", { no_file = true }, empty)
test("oversized file", { size = 65537 }, function(d,e) empty(d); assert(e) end)
test("directory rejected", { kind = "directory" }, function(d,e) empty(d); assert(e) end)
test("special buffer", { buftype = "terminal" }, empty)
test("unreadable file", { unreadable = true }, function(d,e) empty(d); assert(e) end)
test("wrong JSON type", { data = "text" }, function(d,e) empty(d); assert(e) end)
test("JSON array rejected", { data = { "value" } }, function(d,e) empty(d); assert(e) end)
test("false preferences preserved", { data = { autosave = false, auto_root = false, mode42 = false } }, function(d)
  assert(d.autosave == false and d.auto_root == false and d.mode42 == false)
end)
test("42 mode overrides only C++", { data = { mode42 = true, cpp_standard = "c++23", c_standard = "c17", autosave = false } }, function(d)
  assert(d.cpp_standard == "c++98" and d.c_standard == "c17" and d.autosave == false)
  assert(state.data.cpp_standard == "c++23")
end)
print(n .. " tests passed")
