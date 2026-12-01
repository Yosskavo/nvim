
-- Forces the popup to hide markdown markers like ### and `
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.conceallevel = 3
  end,
})

vim.api.nvim_create_user_command("LspTogglePersistent", function()
  local state = require("core.state")
  local enabled = not state.get("lsp_autostart", true)
  if not state.set("lsp_autostart", enabled) then return end
  local names = { "clangd", "ols", "zls", "asm_lsp", "gopls", "pyright", "lua_ls", "bashls", "yamlls", "jsonls" }
  local binaries = { clangd = "clangd", ols = "ols", zls = "zls", asm_lsp = "asm-lsp",
    gopls = "gopls", pyright = "pyright-langserver", lua_ls = "lua-language-server", bashls = "bash-language-server",
    yamlls = "yaml-language-server", jsonls = "vscode-json-language-server" }
  local ok, mason = pcall(require, "mason-lspconfig")
  if ok then vim.list_extend(names, mason.get_installed_servers()) end
  for _, name in ipairs(names) do
    if not enabled or not binaries[name] or vim.fn.executable(binaries[name]) == 1 then
      vim.lsp.enable(name, enabled)
    end
  end
  if not enabled then
    for _, client in ipairs(vim.lsp.get_clients()) do client:stop() end
  end
  vim.notify("LSP autostart " .. (enabled and "enabled" or "disabled")
    .. ". Restart to apply the Mason auto-enable policy.")
end, { desc = "Toggle LSP autostart permanently" })

vim.api.nvim_create_user_command("LspSymbolSearch", function() require("core.navigation").search() end, { desc = "Search project for symbol text (not semantic navigation)" })
vim.api.nvim_create_user_command("LspNavigationInfo", function()
  local nav = require("core.navigation")
  local lines = { "Navigation capabilities for " .. vim.bo.filetype }
  for _, kind in ipairs({ "definition", "declaration", "implementation", "type_definition", "references" }) do
    local names = {}
    for _, client in ipairs(nav.clients(0, kind)) do names[#names + 1] = client.name end
    lines[#lines + 1] = kind .. ": " .. (#names > 0 and table.concat(names, ", ") or "unsupported / no attached server")
  end
  vim.notify(table.concat(lines, "\n"), vim.log.levels.INFO, { title = "LSP navigation" })
end, { desc = "Inspect supported navigation methods" })
