return {
  "folke/persistence.nvim",
  event = "BufReadPre",
  opts = {},
  keys = {
    { "<localleader>ss", function() require("persistence").save() end, desc = "Save session" },
    { "<localleader>sl", function() require("persistence").load() end, desc = "Restore project session" },
    { "<localleader>sL", function() require("persistence").load({ last = true }) end, desc = "Restore last session" },
    { "<localleader>sS", function() require("persistence").select() end, desc = "Select session" },
    { "<localleader>sx", function() require("persistence").stop() end, desc = "Stop session saving" },
  },
}
