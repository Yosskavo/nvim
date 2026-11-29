local map = vim.keymap.set
map("n", "<leader>uS", "<cmd>InvertedSettings<CR>", { desc = "Inverted settings" })
map("n", "<leader>uH", "<cmd>InvertedHealth<CR>", { desc = "Configuration health" })
map("n", "<leader>uP", "<cmd>InvertedProfile<CR>", { desc = "Startup profile" })
map("n", "<leader>uT", "<cmd>InvertedTools<CR>", { desc = "Language tools" })
