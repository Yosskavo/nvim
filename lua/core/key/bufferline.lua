local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Move to previous/next (Shift + h/l)
map('n', '<S-h>', '<Cmd>BufferLineCyclePrev<CR>', vim.tbl_extend("force", opts, { desc = "Previous buffer" }))
map('n', '<S-l>', '<Cmd>BufferLineCycleNext<CR>', vim.tbl_extend("force", opts, { desc = "Next buffer" }))

-- Re-order to previous/next (Alt + < or >)
map('n', '<A-<>', '<Cmd>BufferLineMovePrev<CR>', vim.tbl_extend("force", opts, { desc = "Move buffer left" }))
map('n', '<A->>', '<Cmd>BufferLineMoveNext<CR>', vim.tbl_extend("force", opts, { desc = "Move buffer right" }))

-- Goto buffer in position... (Alt + Number)
map('n', '<A-1>', '<Cmd>BufferLineGoToBuffer 1<CR>', vim.tbl_extend("force", opts, { desc = "Go to buffer 1" }))
map('n', '<A-2>', '<Cmd>BufferLineGoToBuffer 2<CR>', vim.tbl_extend("force", opts, { desc = "Go to buffer 2" }))
map('n', '<A-3>', '<Cmd>BufferLineGoToBuffer 3<CR>', vim.tbl_extend("force", opts, { desc = "Go to buffer 3" }))
map('n', '<A-4>', '<Cmd>BufferLineGoToBuffer 4<CR>', vim.tbl_extend("force", opts, { desc = "Go to buffer 4" }))
map('n', '<A-5>', '<Cmd>BufferLineGoToBuffer 5<CR>', vim.tbl_extend("force", opts, { desc = "Go to buffer 5" }))
map('n', '<A-6>', '<Cmd>BufferLineGoToBuffer 6<CR>', vim.tbl_extend("force", opts, { desc = "Go to buffer 6" }))
map('n', '<A-7>', '<Cmd>BufferLineGoToBuffer 7<CR>', vim.tbl_extend("force", opts, { desc = "Go to buffer 7" }))
map('n', '<A-8>', '<Cmd>BufferLineGoToBuffer 8<CR>', vim.tbl_extend("force", opts, { desc = "Go to buffer 8" }))
map('n', '<A-9>', '<Cmd>BufferLineGoToBuffer 9<CR>', vim.tbl_extend("force", opts, { desc = "Go to buffer 9" }))
map('n', '<A-0>', '<Cmd>BufferLineGoToBuffer -1<CR>', vim.tbl_extend("force", opts, { desc = "Go to last buffer" })) -- Goes to last

-- Pin/unpin buffer
-- Bufferline uses a built-in group for pins
map('n', '<A-p>', '<Cmd>BufferLineTogglePin<CR>', vim.tbl_extend("force", opts, { desc = "Toggle buffer pin" }))

-- Close buffer (Alt + c)
-- Since Bufferline doesn't "own" the buffers, we just use bdelete
map('n', '<A-c>', '<Cmd>bdelete<CR>', vim.tbl_extend("force", opts, { desc = "Close buffer" }))

-- Magic buffer-picking mode (Control + p)
map('n', '<C-p>', '<Cmd>BufferLinePick<CR>', vim.tbl_extend("force", opts, { desc = "Pick buffer" }))
map('n', '<C-s-p>', '<Cmd>BufferLinePickClose<CR>', vim.tbl_extend("force", opts, { desc = "Pick buffer to close" }))

-- Sort automatically by... (Space + b + letter)
map('n', '<leader>bb', '<Cmd>BufferLineSortByTabs<CR>', vim.tbl_extend("force", opts, { desc = "Sort buffers by tabs" }))
map('n', '<leader>bn', '<Cmd>BufferLineSortByExtension<CR>', vim.tbl_extend("force", opts, { desc = "Sort buffers by extension" })) -- Sorts by file type
map('n', '<leader>bd', '<Cmd>BufferLineSortByDirectory<CR>', vim.tbl_extend("force", opts, { desc = "Sort buffers by directory" }))

-- Extra helper: Close all buffers except current
map('n', '<leader>ba', '<Cmd>BufferLineCloseOthers<CR>', vim.tbl_extend("force", opts, { desc = "Close other buffers" }))
