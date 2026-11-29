return {
  "mason-org/mason-lspconfig.nvim",
  lazy = false,
  dependencies = {
    "mason-org/mason.nvim",
    "neovim/nvim-lspconfig",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    require("config.mason-lspconfig").setup()
  end,
}

