vim.api.nvim_create_user_command("InvertedFeatures", function() require("core.features").menu() end, { desc = "Manage optional plugin groups" })
vim.api.nvim_create_user_command("InvertedKeyAudit", function()
  local lines = { "Active keymap audit (normal and visual modes)", "" }
  for _, mode in ipairs({ "n", "x" }) do
    local global = {}
    for _, mapping in ipairs(vim.api.nvim_get_keymap(mode)) do global[mapping.lhs] = mapping end
    for _, mapping in ipairs(vim.api.nvim_buf_get_keymap(0, mode)) do
      local other = global[mapping.lhs]
      if other then
        lines[#lines + 1] = mode .. " " .. mapping.lhs .. ": " .. (mapping.desc or mapping.rhs or "buffer callback")
          .. " shadows " .. (other.desc or other.rhs or "global callback")
      end
    end
  end
  if #lines == 2 then lines[#lines + 1] = "No buffer-local shadows detected." end
  lines[#lines + 1] = "Shadows may be intentional. Overwritten global mappings cannot be recovered from the active map table."
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = "wipe"
  vim.cmd("botright split")
  vim.api.nvim_win_set_buf(0, buf)
  vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf })
end, { desc = "Inspect active keymap shadows" })
