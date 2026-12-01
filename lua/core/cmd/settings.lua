local state = require("core.state")
local function toggle(key, default)
  local value = not state.get(key, default)
  if state.set(key, value) then vim.notify(key .. ": " .. tostring(value)) end
end
vim.api.nvim_create_user_command("InvertedSettings", function()
  local items = {
    { "Autosave: " .. tostring(state.get("autosave", true)), function() toggle("autosave", true) end },
    { "Automatic project root: " .. tostring(state.get("auto_root", true)), function() toggle("auto_root", true) end },
    { "LSP autostart", function() vim.cmd("LspTogglePersistent") end },
    { "Transparency", function() vim.cmd("TP") end },
    { "Theme", function() vim.cmd("Switcheroo") end },
    { "Focus mode", function() vim.cmd("ZenMode") end },
    { "Project overview", function() vim.cmd("ProjectOverview") end },
    { "42 project profile", function() vim.cmd("Mode42") end },
    { "Project settings", function() vim.cmd("ProjectSettings") end },
    { "Optional features", function() vim.cmd("InvertedFeatures") end },
    { "Startup recovery", function() vim.cmd("InvertedRecovery") end },
    { "Keymap settings", function() vim.cmd("KeymapSettings") end },
  }
  vim.ui.select(items, { prompt = "Inverted settings", format_item = function(item) return item[1] end },
    function(item) if item then item[2]() end end)
end, {})
vim.api.nvim_create_user_command("ProjectSettings", function()
  local path = require("core.project").root() .. "/.inverted.json"
  if vim.fn.filereadable(path) == 0 then
    local ok = vim.fn.writefile({ "{", '  "auto_root": true,', '  "autosave": true,', '  "cpp_standard": "c++20",', '  "c_standard": "c17"', "}" }, path)
    if ok ~= 0 then vim.notify("Cannot create " .. path, vim.log.levels.ERROR); return end
  end
  vim.cmd.edit(vim.fn.fnameescape(path))
end, {})
