local backup = require("core.backup").create
local function run()
  backup(function(ok, message)
    vim.notify(ok and ("Configuration backup: " .. message) or ("Backup failed: " .. message),
      ok and vim.log.levels.INFO or vim.log.levels.ERROR)
  end)
end
for _, name in ipairs({ "ConfigBackup", "InvertedBackup" }) do
  vim.api.nvim_create_user_command(name, run, { desc = "Create local configuration backup" })
end
return { backup = backup }
