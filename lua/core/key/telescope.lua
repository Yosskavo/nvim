--- for telescope || files
local function builtin(name)
    return function()
        require("telescope.builtin")[name]()
    end
end
vim.keymap.set('n', '<leader><leader>', builtin("find_files"), { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin("live_grep"), { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin("buffers"), { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin("help_tags"), { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fH', builtin("highlights"), { desc = 'Telescope the highlights' })
vim.keymap.set('n', '<leader>fp', '<cmd>SearchGitProjects<CR>', { desc = 'Search Git projects' })
vim.keymap.set('n', '<localleader>sw', builtin("spell_suggest"), { desc = 'Spell suggestions' })
