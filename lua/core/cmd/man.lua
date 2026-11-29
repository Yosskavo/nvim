-- Keep native :Man intact and offer an optional floating view.
vim.api.nvim_create_user_command("FloatMan", function(opts)
  local topic = opts.args ~= "" and opts.args or vim.fn.expand("<cword>")
  if topic == "" then return end
  if vim.fn.executable("man") ~= 1 then
    vim.notify("man is not installed", vim.log.levels.WARN)
    return
  end
  local original = vim.api.nvim_get_current_win()
  local ok, err = pcall(vim.cmd, { cmd = "Man", args = vim.split(topic, "%s+", { trimempty = true }), mods = { silent = true } })
  if not ok then vim.notify(tostring(err), vim.log.levels.WARN); return end
  local buf = vim.api.nvim_get_current_buf()
  if vim.bo[buf].filetype ~= "man" then return end
  local win = vim.api.nvim_get_current_win()
  if win == original or vim.o.columns < 24 or vim.o.lines < 10 then return end
  local width = math.max(1, math.floor(vim.o.columns * 0.8))
  local height = math.max(1, math.floor(vim.o.lines * 0.7))
  local converted = pcall(vim.api.nvim_win_set_config, win, {
    relative = "editor", width = width, height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    border = "rounded", style = "minimal", title = " Manual ", title_pos = "center",
  })
  if converted then vim.wo[win].winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder" end
end, { nargs = "*", desc = "Open a native manual page in a floating window" })
