return {
  "folke/zen-mode.nvim",
  cmd = "ZenMode",
  keys = { { "<localleader>z", "<cmd>ZenMode<CR>", desc = "Focus mode" } },
  opts = {
    window = { width = 0.8, options = { number = false, relativenumber = false, signcolumn = "no", foldcolumn = "0" } },
    plugins = { options = { enabled = true, laststatus = 0, ruler = false, showcmd = false } },
  },
}
