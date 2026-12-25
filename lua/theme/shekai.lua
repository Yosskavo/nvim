local checkout = vim.fn.expand("~/projects/shekai.nvim")

return {
  "yosskavo/shekai.nvim",
  dir = vim.uv.fs_stat(checkout .. "/colors/shekai.lua") and checkout or nil,
  lazy = false,
  priority = 1000,
}
