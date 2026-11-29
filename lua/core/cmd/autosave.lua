local group = vim.api.nvim_create_augroup("SimpleAutoSave", { clear = true })
local reported = {}
vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged" }, {
  group = group,
  callback = function(args)
    local buf = args.buf
    if not vim.api.nvim_buf_is_valid(buf) or not vim.bo[buf].modified
      or vim.bo[buf].buftype ~= "" or not vim.bo[buf].modifiable
      or vim.bo[buf].readonly or vim.api.nvim_buf_get_name(buf) == "" then return end
    if not require("core.state").get("autosave", true) then return end
    local project = require("core.project")
    if not project.settings(project.root(buf)).autosave then return end
    local ok, err = pcall(vim.api.nvim_buf_call, buf, function()
      vim.cmd("silent update")
    end)
    if ok then
      reported[buf] = nil
    elseif reported[buf] ~= tostring(err) then
      reported[buf] = tostring(err)
      vim.notify("Autosave failed: " .. tostring(err), vim.log.levels.WARN)
    end
  end,
})
vim.api.nvim_create_autocmd("BufWipeout", {
  group = group,
  callback = function(args) reported[args.buf] = nil end,
})
