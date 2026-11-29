return {
  "carlos-algms/agentic.nvim",
  opts = {
    provider = vim.env.INVERTED_AI_PROVIDER or "opencode-acp",
    windows = { position = "right", width = "40%" },
  },
  keys = {
    { "<leader>ai", function() require("agentic").toggle({ auto_add_to_context = false }) end, desc = "AI: Toggle chat" },
    { "<leader>as", function() require("agentic").switch_provider() end, desc = "AI: Switch provider" },
    { "<leader>an", function() require("agentic").new_session() end, desc = "AI: New session" },
    { "<leader>ax", function() require("agentic").stop_generation() end, desc = "AI: Stop generation" },
    { "<leader>ar", function() require("agentic").restore_session() end, desc = "AI: Restore session" },
    { "<leader>ac", function() require("agentic").add_selection_or_file_to_context() end, mode = { "n", "v" }, desc = "AI: Add context" },
    { "<leader>ad", function() require("agentic").add_current_line_diagnostics() end, desc = "AI: Add diagnostic" },
  },
}
