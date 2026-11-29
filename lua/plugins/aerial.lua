return {
  "stevearc/aerial.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  cmd = { "AerialToggle", "AerialOpen", "AerialClose" },
  keys = {
    { "<localleader>o", "<cmd>AerialToggle<CR>", desc = "Toggle code outline" },
  },
  opts = {
    backends = { "lsp", "treesitter", "markdown", "man" },
    layout = { default_direction = "right", min_width = 24, max_width = 40 },
  },
}
