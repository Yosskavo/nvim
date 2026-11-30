local M = {}
local profiles = {
  c = { "cc", "clangd", "clang-format", "make", "valgrind" },
  cpp = { "c++", "clangd", "clang-format", "cmake", "lldb-dap" },
  go = { "go", "gopls", "dlv", "gofmt" },
  python = { "python3", "pyright-langserver", "ruff", "debugpy-adapter" },
  lua = { "lua", "lua-language-server", "stylua" },
  zig = { "zig", "zls", "lldb-dap" },
  odin = { "odin", "ols", "odinfmt" },
  asm = { "cc", "asm-lsp", "objdump" },
  nasm = { "nasm", "asm-lsp", "objdump" },
}
function M.tools(ft, school)
  local out = {}
  for _, bin in ipairs(profiles[ft] or {}) do out[#out + 1] = bin end
  if school and ft == "c" then
    out[#out + 1] = "norminette"
    out[#out + 1] = "c_formatter_42"
  end
  return out
end
function M.builds(root, exists, executable)
  local out = {}
  local function add(name, args, marker)
    if executable(args[1]) and exists(root .. "/" .. marker) then
      out[#out + 1] = { name = name, cmd = args, cwd = root }
    end
  end
  add("Make: build", { "make" }, "Makefile")
  add("CMake: configure", { "cmake", "-S", ".", "-B", "build", "-DCMAKE_EXPORT_COMPILE_COMMANDS=ON" }, "CMakeLists.txt")
  if exists(root .. "/build/CMakeCache.txt") then
    add("CMake: build", { "cmake", "--build", "build" }, "CMakeLists.txt")
  end
  add("Go: build", { "go", "build", "./..." }, "go.mod")
  add("Go: test", { "go", "test", "./..." }, "go.mod")
  add("Zig: build", { "zig", "build" }, "build.zig")
  add("Zig: test", { "zig", "build", "test" }, "build.zig")
  add("Python: pytest", { "python3", "-m", "pytest" }, "pyproject.toml")
  add("Odin: check", { "odin", "check", "." }, "ols.json")
  return out
end
return M
