local M = {}

function M.setup()
  local overseer = require("overseer")
  overseer.setup({})
  local tasks = {
    { name = "CMake: build", cmd = { "cmake", "--build", "build" }, marker = "CMakeLists.txt", bin = "cmake" },
    { name = "Go: test packages", cmd = { "go", "test", "./..." }, marker = "go.mod", bin = "go" },
    { name = "Python: pytest", cmd = { "python3", "-m", "pytest" }, bin = "python3" },
    { name = "Zig: build", cmd = { "zig", "build" }, marker = "build.zig", bin = "zig" },
    { name = "Zig: build tests", cmd = { "zig", "build", "test" }, marker = "build.zig", bin = "zig" },
    { name = "Odin: check package", cmd = { "odin", "check", "." }, bin = "odin" },
  }
  for _, item in ipairs(tasks) do
    local task = item
    overseer.register_template({
      name = task.name,
      condition = {
        callback = function(opts)
          return vim.fn.executable(task.bin) == 1
            and (not task.marker or vim.fn.filereadable((opts.dir or vim.fn.getcwd()) .. "/" .. task.marker) == 1)
        end,
      },
      builder = function()
        return { cmd = vim.deepcopy(task.cmd), cwd = vim.fn.getcwd(), components = { "default" } }
      end,
    })
  end
end

return M
