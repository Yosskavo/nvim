vim.api.nvim_create_autocmd("LspAttach", {
--   callback = function(args)
--     local border = "rounded"
--
--     -- Apply rounded borders to hover and signature help for the attached client
--     vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
--       vim.lsp.handlers.hover, {
--         border = border,
--       }
--     )
--
--     vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(
--       vim.lsp.handlers.signature_help, {
--         border = border,
--       }
--     )
--   end,
-- })
--
-- vim.api.nvim_create_autocmd('ColorScheme', {
--   callback = function()
--     vim.api.nvim_set_hl(0, 'LspReferenceTarget', {fg = "#112233"})
--   end,
-- })
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.server_capabilities.semanticTokensProvider then
      client.server_capabilities.semanticTokensProvider = nil
    end
  end,
})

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
  local names = { "clangd", "ols" }
  local ok, mason = pcall(require, "mason-lspconfig")
  if ok then vim.list_extend(names, mason.get_installed_servers()) end
  for _, name in ipairs(names) do
    if not enabled or name ~= "clangd" and name ~= "ols" or vim.fn.executable(name) == 1 then
      vim.lsp.enable(name, enabled)
    end
  end
  if not enabled then
    for _, client in ipairs(vim.lsp.get_clients()) do client:stop() end
  end
  vim.notify("LSP autostart " .. (enabled and "enabled" or "disabled")
    .. ". Restart to apply the Mason auto-enable policy.")
end, { desc = "Toggle LSP autostart permanently" })
