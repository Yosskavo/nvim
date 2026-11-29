local map = vim.keymap.set
map("n", "<localleader>ps", "<cmd>ProjectSettings<CR>", { desc = "Project language settings" })
map("n", "<localleader>pt", "<cmd>DevTools<CR>", { desc = "Install development tools" })
map("n", "<localleader>ph", "<cmd>InvertedHealth<CR>", { desc = "Development health" })
map("n", "<localleader>pp", "<cmd>InvertedProfile<CR>", { desc = "Startup profile" })
map("n", "<localleader>pk", "<cmd>KeymapSettings<CR>", { desc = "Keymap settings" })
map("n", "<localleader>pb", "<cmd>ConfigBackup<CR>", { desc = "Back up configuration" })
