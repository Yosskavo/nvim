local M = {}
function M.setup()
  local dap, ui = require("dap"), require("dapui")
  ui.setup()
  dap.listeners.after.event_initialized.inverted = function() ui.open() end
  dap.listeners.before.event_terminated.inverted = function() ui.close() end
  dap.listeners.before.event_exited.inverted = function() ui.close() end
  local function adapter_path(name)
    local local_path = vim.fn.stdpath("data") .. "/mason/bin/" .. name
    if vim.fn.executable(local_path) == 1 then return local_path end
    return vim.fn.exepath(name)
  end
  dap.adapters.lldb = function(callback)
    local exe = adapter_path("lldb-dap")
    if exe == "" then exe = adapter_path("lldb-vscode") end
    if exe == "" then
      local codelldb = adapter_path("codelldb")
      if codelldb == "" then
        vim.notify("Install codelldb or lldb-dap before debugging", vim.log.levels.WARN)
        return
      end
      callback({ type = "server", port = "${port}", executable = { command = codelldb, args = { "--port", "${port}" } } })
      return
    end
    callback({ type = "executable", command = exe, name = "lldb" })
  end
  local native = {
    {
      name = "Launch compiled executable", type = "lldb", request = "launch",
      program = function()
        local path = vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
        if path == "" or vim.fn.executable(path) ~= 1 then return dap.ABORT end
        return vim.fn.fnamemodify(path, ":p")
      end,
      cwd = "${workspaceFolder}", stopOnEntry = false,
    },
  }
  for _, ft in ipairs({ "c", "cpp", "zig", "odin", "asm", "nasm" }) do
    dap.configurations[ft] = vim.deepcopy(native)
  end
  local dlv = adapter_path("dlv")
  require("dap-go").setup({ delve = { path = dlv ~= "" and dlv or "dlv" } })
  local python = vim.env.INVERTED_DEBUGPY or adapter_path("debugpy-adapter")
  if python == "" then python = vim.fn.exepath("python3") end
  if python ~= "" then require("dap-python").setup(python) end
end
return M
