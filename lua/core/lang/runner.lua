local M = {}
local unpack_args = table.unpack or unpack

function M.plan(ext, file, cwd, opts)
  opts = opts or {}
  local cpp = { cpp = true, cc = true, cxx = true, C = true }
  local c_header = ext == "h"
  local cpp_header = ({ hpp = true, hh = true, hxx = true, ipp = true, tpp = true, inl = true })[ext]
  if ext == "c" or cpp[ext] or c_header or cpp_header then
    local is_cpp = cpp[ext] or cpp_header or (c_header and opts.filetype == "cpp")
    local compiler = is_cpp and (opts.cpp_compiler or "c++") or (opts.c_compiler or "cc")
    local standard = is_cpp and (opts.cpp_standard or "c++20") or (opts.c_standard or "c17")
    local lang = is_cpp and "c++" or "c"
    local flags = { compiler, "-std=" .. standard, "-Wall", "-Wextra", "-x", lang }
    local check = { unpack_args(flags) }
    check[#check + 1] = "-fsyntax-only"
    check[#check + 1] = file
    local run
    if not c_header and not cpp_header then
      run = { "sh", "-c",
        [=[trap 'rm -f -- "$2"' EXIT; "$1" "$3" -o "$2" "-std=$4" && "$2"]=],
        "runner", compiler, assert(opts.temp), file, standard }
    end
    return { check = check, run = run, cwd = cwd, title = lang .. " (" .. standard .. ")" }
  elseif ext == "go" then
    local target = opts.go_project and "." or file
    return { check = { "go", "vet", target }, run = { "go", "run", target }, cwd = cwd, title = "Go" }
  elseif ext == "py" then
    local python = opts.python or "python3"
    return { check = { python, "-c",
      "import sys, tokenize; p=sys.argv[1]; compile(tokenize.open(p).read(), p, 'exec')", file },
      run = { python, file }, cwd = cwd, title = "Python" }
  elseif ext == "lua" then
    local checker = opts.lua_checker or "luac"
    return { check = { checker, checker == "luajit" and "-bl" or "-p", file },
      run = { opts.lua or "lua", file }, cwd = cwd, title = "Lua" }
  elseif ext == "zig" then
    return { check = { "zig", "ast-check", file }, run = { "zig", "run", file },
      cwd = cwd, title = "Zig syntax" }
  elseif ext == "odin" then
    return { check = { "odin", "check", "." }, run = { "odin", "run", "." }, cwd = cwd, title = "Odin package" }
  elseif ext == "asm" or ext == "nasm" then
    return { check = { "nasm", "-f", opts.nasm_format or "elf64", "-o", "/dev/null", file },
      cwd = cwd, title = "NASM assembly" }
  elseif ext == "s" or ext == "S" then
    return { check = { opts.c_compiler or "cc", "-c", file, "-o", "/dev/null" },
      cwd = cwd, title = "GNU assembly" }
  end
  return nil, "No runner configured for ." .. ext
end

return M
