local function backup(callback)
  local dir = vim.fn.stdpath("state") .. "/config-backups"
  local config = vim.fn.stdpath("config")
  if vim.fn.executable("git") ~= 1 then callback(false, "git is required"); return end
  vim.fn.mkdir(dir, "p", 448)
  local target = dir .. "/" .. os.date("%Y%m%d-%H%M%S") .. "-" .. tostring((vim.uv or vim.loop).hrtime()) .. ".tar.gz"
  -- Archive the committed revision only, not credentials or untracked personal files.
  vim.system({ "git", "-C", config, "archive", "--format=tar.gz", "-o", target, "HEAD" },
    { text = true }, vim.schedule_wrap(function(result)
      if result.code ~= 0 then
        pcall(vim.fn.delete, target)
        callback(false, result.stderr or "Backup failed")
      else
        callback(true, target)
      end
    end))
end
vim.api.nvim_create_user_command("InvertedBackup", function()
  backup(function(ok, result)
    vim.notify(ok and ("Backup saved: " .. result) or result,
      ok and vim.log.levels.INFO or vim.log.levels.ERROR)
  end)
end, {})
return { backup = backup }
