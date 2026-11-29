local group = vim.api.nvim_create_augroup("InvertedTreesitter", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(args)
    if vim.bo[args.buf].buftype ~= "" and vim.bo[args.buf].filetype ~= "man" then return end
    pcall(vim.treesitter.start, args.buf)
  end,
})
