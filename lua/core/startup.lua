local M = { errors = {}, timings = {}, started = (vim.uv or vim.loop).hrtime() }
function M.record(name, err)
  M.errors[#M.errors + 1] = { name = name, error = tostring(err) }
end
function M.step(name, fn)
  local start = (vim.uv or vim.loop).hrtime()
  local ok, result = xpcall(fn, debug.traceback)
  M.timings[#M.timings + 1] = { name = name, ms = ((vim.uv or vim.loop).hrtime() - start) / 1e6 }
  if not ok then M.record(name, result) end
  return ok
end
function M.report()
  local lines = { "Inverted startup diagnostics", "", "Mode: " .. (vim.g.inverted_safe_mode == 1 and "safe" or (vim.env.INVERTED_LOW_RESOURCE == "1" and "low resource" or "normal")), "" }
  for _, entry in ipairs(M.timings) do
    lines[#lines + 1] = string.format("%-24s %8.2f ms", entry.name, entry.ms)
  end
  lines[#lines + 1] = ""
  lines[#lines + 1] = "Captured errors: " .. #M.errors
  for _, err in ipairs(M.errors) do
    lines[#lines + 1] = err.name
    vim.list_extend(lines, vim.split(err.error, "\n", { plain = true }))
  end
  lines[#lines + 1] = ""
  lines[#lines + 1] = "See :messages and :checkhealth for errors outside the startup wrapper."
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = "wipe"
  vim.cmd("botright split")
  vim.api.nvim_win_set_buf(0, buf)
  vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf })
end
function M.commands()
  vim.api.nvim_create_user_command("InvertedRecovery", M.report, { desc = "Show captured startup errors and timings" })
end
return M
