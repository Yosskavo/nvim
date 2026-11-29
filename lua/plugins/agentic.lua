return {
  "carlos-algms/agentic.nvim",
  opts = {
    provider = vim.env.INVERTED_AI_PROVIDER or "opencode-acp",
    windows = { position = "right", width = "40%" },
  },
  keys = {
    { "<localleader>ai", function() require("agentic").toggle({ auto_add_to_context = false }) end, desc = "AI: Toggle chat" },
    { "<localleader>as", function() require("agentic").switch_provider() end, desc = "AI: Switch provider" },
    { "<localleader>an", function() require("agentic").new_session() end, desc = "AI: New session" },
    { "<localleader>ax", function() require("agentic").stop_generation() end, desc = "AI: Stop generation" },
    { "<localleader>ar", function() require("agentic").restore_session() end, desc = "AI: Restore session" },
    { "<localleader>ac", function() require("agentic").add_selection_or_file_to_context() end, mode = { "n", "v" }, desc = "AI: Add context" },
    { "<localleader>ad", function() require("agentic").add_current_line_diagnostics() end, desc = "AI: Add diagnostic" },
  },
}
