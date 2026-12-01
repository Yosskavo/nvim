local map = vim.keymap.set
map("n", "<leader>uS", "<cmd>InvertedSettings<CR>", { desc = "Inverted settings" })
map("n", "<leader>uH", "<cmd>InvertedHealth<CR>", { desc = "Configuration health" })
map("n", "<leader>uP", "<cmd>InvertedProfile<CR>", { desc = "Startup profile" })
map("n", "<leader>uT", "<cmd>InvertedTools<CR>", { desc = "Language tools" })

map("n", "<leader>uR", "<cmd>InvertedRecovery<CR>", { desc = "Startup recovery" })
map("n", "<leader>uF", "<cmd>InvertedFeatures<CR>", { desc = "Optional features" })
map("n", "<leader>uK", "<cmd>InvertedKeyAudit<CR>", { desc = "Keymap audit" })

map("n", "<localleader>po", "<cmd>ProjectOverview<CR>", { desc = "Project overview" })
map("n", "<localleader>pb", "<cmd>ProjectBuild<CR>", { desc = "Choose build task" })
map("n", "<localleader>f4", "<cmd>Mode42<CR>", { desc = "Toggle 42 profile" })
map("n", "<localleader>pS", "<cmd>ProjectSettings<CR>", { desc = "Project settings" })

map("n", "<localleader>pa", "<cmd>ProjectBookmark<CR>", { desc = "Bookmark project" })
map("n", "<localleader>pl", "<cmd>ProjectBookmarks<CR>", { desc = "Find bookmarked projects" })
map("n", "<leader>uB", "<cmd>InvertedBackup<CR>", { desc = "Backup configuration" })
map("n", "<leader>uO", "<cmd>InvertedRollback<CR>", { desc = "Export recovery backup" })
