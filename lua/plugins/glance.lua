return {
  "dnlhc/glance.nvim",
  cmd = "Glance",
  keys = {
    { "<leader>gd", "<cmd>Glance definitions<CR>", desc = "Peek definition" },
    { "<leader>gR", "<cmd>Glance references<CR>", desc = "Peek references" },
    { "<leader>gY", "<cmd>Glance type_definitions<CR>", desc = "Peek type definition" },
    { "<leader>gM", "<cmd>Glance implementations<CR>", desc = "Peek implementation" },
  },
  config = function()
    require('config.glance').setup()
  end,
}
