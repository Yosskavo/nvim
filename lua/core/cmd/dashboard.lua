-- WinClosed reports a window id in args.match, not a reliable closed buffer.
-- Remember the Lazy window while it exists, and restore only an empty editor.
local group = vim.api.nvim_create_augroup("LazyDashboardFallback", { clear = true })
local lazy_windows = {}
vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter", "WinEnter" }, {
  group = group,
  callback = function()
    local win = vim.api.nvim_get_current_win()
    if vim.bo.filetype == "lazy" then lazy_windows[win] = true
    else lazy_windows[win] = nil end
  end,
})
vim.api.nvim_create_autocmd("WinClosed", {
  group = group,
  callback = function(args)
    local win = tonumber(args.match)
    if not win or not lazy_windows[win] then return end
    lazy_windows[win] = nil
    vim.schedule(function()
      if vim.fn.winnr("$") ~= 1 or vim.bo.modified or vim.bo.buftype ~= ""
        or vim.bo.filetype ~= "" or vim.api.nvim_buf_get_name(0) ~= ""
        or vim.api.nvim_buf_line_count(0) ~= 1
        or vim.api.nvim_get_current_line() ~= "" then return end
      pcall(vim.cmd, "Dashboard")
    end)
  end,
})
