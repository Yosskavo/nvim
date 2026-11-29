local map = vim.keymap.set
map("n", "<leader>fi", "<cmd>Images<CR>", { desc = "Find project images" })
map("n", "<localleader>ih", "<cmd>ImageHover<CR>", { desc = "Preview image under cursor" })
map("n", "<localleader>io", "<cmd>ImageExternal<CR>", { desc = "Open image externally" })
