local M = {}

function M.check_syntax()
  local file = vim.fn.expand("%:p")
  local cpp = vim.bo.filetype == "cpp"
  local compiler = cpp and "c++" or "cc"
  local project = require("core.project_settings").read(0)
  local standard = cpp and (project.cpp_standard or vim.g.inverted_cpp_standard or "c++20") or (project.c_standard or vim.g.inverted_c_standard or "c17")
  local output = vim.fn.systemlist({ compiler, "-std=" .. standard, "-Wall", "-Wextra", "-fsyntax-only", file })
  return output, "Compiler check (" .. standard .. ")"
end

return M
