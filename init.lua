local startup = require("core.startup")
startup.commands()
startup.step("options", function() require("core.option") end)
if vim.env.INVERTED_SAFE_MODE == "1" then
  vim.g.inverted_safe_mode = 1
else
  local ready = startup.step("plugins", function() require("core.lazy") end)
  if ready then
    startup.step("theme", function() require("core.theme").setup() end)
    startup.step("keymaps", function() require("core.keymaps") end)
    startup.step("language runner", function() require("core.syntax") end)
    startup.step("commands", function() require("core.autocmd") end)
  else
    vim.g.inverted_safe_mode = 1
  end
end
if vim.g.inverted_safe_mode == 1 then
  vim.cmd.colorscheme("habamax")
  vim.api.nvim_create_user_command("InvertedConfig", function()
    vim.cmd.edit(vim.fn.fnameescape(vim.fn.stdpath("config") .. "/init.lua"))
  end, {})
end
if #startup.errors > 0 then
  vim.schedule(function()
    vim.notify("Startup errors detected. Open :InvertedRecovery", vim.log.levels.ERROR)
  end)
end
