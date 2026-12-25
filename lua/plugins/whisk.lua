return {
  "josstei/whisk.nvim",
  -- Neovide already animates the cursor and viewport.
  cond = function() return not vim.g.neovide end,
  event = "VeryLazy",
  opts = {},
}
