local M = {}
M.optional = {
  ["AI agents"] = { "agentic.nvim" },
  ["Animations"] = { "whisk.nvim", "smear-cursor.nvim" },
  ["Discord presence"] = { "cord.nvim" },
  ["Debugger"] = { "nvim-dap", "nvim-dap-ui", "nvim-dap-go", "nvim-dap-python" },
  ["Testing"] = { "neotest", "neotest-python", "neotest-golang", "neotest-plenary" },
  ["Image paste"] = { "img-clip.nvim" },
}
function M.enabled(name)
  local low = vim.env.INVERTED_LOW_RESOURCE == "1"
  if low and (name == "Animations" or name == "Discord presence") then return false end
  return require("core.state").get("feature:" .. name, true)
end
function M.overrides()
  local specs = {}
  for name, plugins in pairs(M.optional) do
    if not M.enabled(name) then
      for _, plugin in ipairs(plugins) do
        specs[#specs + 1] = { name = plugin, optional = true, enabled = false }
      end
    end
  end
  return specs
end
function M.menu()
  local items = {}
  for name in pairs(M.optional) do items[#items + 1] = name end
  table.sort(items)
  vim.ui.select(items, { prompt = "Optional features (restart required)", format_item = function(name)
    return (M.enabled(name) and "[on]  " or "[off] ") .. name
  end }, function(name)
    if not name then return end
    local state = require("core.state")
    if state.set("feature:" .. name, not state.get("feature:" .. name, true)) then
      vim.notify("Saved. Restart Neovim to apply. Low-resource mode can override animation/presence preferences.")
    end
  end)
end
return M
