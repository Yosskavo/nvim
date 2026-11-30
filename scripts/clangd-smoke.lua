-- Real Neovim + clangd integration, without third-party plugins.
vim.opt.rtp:prepend(vim.fn.getcwd())
assert(vim.fn.executable("clangd") == 1, "clangd is required for this check")
local root = vim.fn.tempname()
vim.fn.mkdir(root, "p")
local header, source = root .. "/math_helpers.h", root .. "/main.c"
local client_id
local ok, err = xpcall(function()
  vim.fn.writefile({ "static inline int sum(int a, int b) { return a + b; }" }, header)
  vim.fn.writefile({ '#include "math_helpers.h"', "int main(void) { return sum(1, 2); }" }, source)
  vim.cmd.edit(vim.fn.fnameescape(source))
  local origin = vim.api.nvim_get_current_buf()
  client_id = assert(vim.lsp.start({
    name = "clangd-smoke", cmd = { "clangd", "--background-index=false" },
    root_dir = root, capabilities = vim.lsp.protocol.make_client_capabilities(),
  }))
  assert(vim.wait(15000, function()
    local client = vim.lsp.get_client_by_id(client_id)
    return client and client.initialized and #vim.lsp.get_clients({ bufnr = origin, method = "textDocument/definition" }) > 0
  end, 50), "clangd did not initialize")
  local line = vim.api.nvim_buf_get_lines(origin, 1, 2, false)[1]
  vim.api.nvim_win_set_cursor(0, { 2, assert(line:find("sum", 1, true)) - 1 })
  require("core.navigation").go("definition")
  assert(vim.wait(10000, function()
    return vim.api.nvim_buf_get_name(0) == header
  end, 50), "definition did not jump to header")
  vim.cmd("pop")
  assert(vim.api.nvim_get_current_buf() == origin, "tag stack did not return to source")
  print("PASS real clangd cross-file definition and tag-stack return")
end, debug.traceback)
if client_id then
  local client = vim.lsp.get_client_by_id(client_id)
  if client then client:stop(true) end
end
vim.fn.delete(root, "rf")
assert(ok, err)
