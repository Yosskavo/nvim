return {
  "stevearc/overseer.nvim",
  cmd = { "OverseerRun", "OverseerToggle", "OverseerRunCmd", "OverseerTaskAction" },
  keys = {
    { "<localleader>tr", "<cmd>OverseerRun<CR>", desc = "Run task" },
    { "<localleader>tl", "<cmd>OverseerToggle<CR>", desc = "Task list" },
  },
  config = function() require("config.tasks").setup() end,
}
