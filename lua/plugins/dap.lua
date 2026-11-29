return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui", "nvim-neotest/nvim-nio",
    "mfussenegger/nvim-dap-python", "leoluz/nvim-dap-go",
  },
  cmd = { "DapContinue", "DapToggleBreakpoint", "DapTerminate" },
  keys = {
    { "<F5>", function() require("dap").continue() end, desc = "Debug: continue/start" },
    { "<F9>", function() require("dap").toggle_breakpoint() end, desc = "Debug: breakpoint" },
    { "<F10>", function() require("dap").step_over() end, desc = "Debug: step over" },
    { "<F11>", function() require("dap").step_into() end, desc = "Debug: step into" },
    { "<F12>", function() require("dap").step_out() end, desc = "Debug: step out" },
    { "<localleader>db", function() require("dap").toggle_breakpoint() end, desc = "Debug: breakpoint" },
    { "<localleader>du", function() require("dapui").toggle() end, desc = "Debug: toggle UI" },
    { "<localleader>dx", function() require("dap").terminate() end, desc = "Debug: terminate" },
    { "<localleader>de", function() require("dapui").eval() end, mode = { "n", "v" }, desc = "Debug: evaluate" },
  },
  config = function() require("config.dap").setup() end,
}
