local M = {}

function M.check_syntax()
  local file = vim.fn.expand("%:p")
  local cpp = vim.bo.filetype == "cpp"
  local compiler = cpp and "c++" or "cc"
  local standard = cpp and (vim.g.inverted_cpp_standard or "c++20") or (vim.g.inverted_c_standard or "c17")
  local output = vim.fn.systemlist({ compiler, "-std=" .. standard, "-Wall", "-Wextra", "-fsyntax-only", file })
  return output, "Compiler check (" .. standard .. ")"
end

return M
