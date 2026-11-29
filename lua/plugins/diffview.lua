return {
  "sindrets/diffview.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewRefresh" },
  keys = {
    { "<localleader>gd", "<cmd>DiffviewOpen<CR>", desc = "Git diff" },
    { "<localleader>gh", "<cmd>DiffviewFileHistory<CR>", desc = "Git history" },
    { "<localleader>gf", "<cmd>DiffviewFileHistory %<CR>", desc = "File history" },
  },
  opts = {},
}
