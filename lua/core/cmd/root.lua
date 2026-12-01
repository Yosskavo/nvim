local project = require("core.project")
local group = vim.api.nvim_create_augroup("InvertedRoot", { clear = true })
vim.api.nvim_create_autocmd("BufEnter", {
  group = group,
  callback = function(args)
    if vim.bo[args.buf].buftype ~= "" or vim.api.nvim_buf_get_name(args.buf) == "" then return end
    local root = project.root(args.buf)
    if require("core.state").get("auto_root", true) and project.settings(root).auto_root then
      if vim.fn.getcwd() ~= root then
        local ok, err = pcall(vim.fn.chdir, root)
        if not ok then vim.notify("Cannot switch project root: " .. tostring(err), vim.log.levels.WARN) end
      end
    end
  end,
})
