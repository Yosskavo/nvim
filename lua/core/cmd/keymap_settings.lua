local path = vim.fn.stdpath("config") .. "/lua/core/key/zz_local_overrides.lua"

vim.api.nvim_create_user_command("KeymapSettings", function()
  vim.ui.select({ "Search current keymaps", "Edit local overrides" }, { prompt = "Keymap settings" }, function(choice)
    if choice == "Search current keymaps" then
      require("telescope.builtin").keymaps()
    elseif choice == "Edit local overrides" then
      vim.cmd.edit(vim.fn.fnameescape(path))
      if vim.api.nvim_buf_line_count(0) == 1 and vim.api.nvim_get_current_line() == "" then
        vim.api.nvim_buf_set_lines(0, 0, -1, false, {
          "-- Personal keymaps. Save and restart Neovim.",
          "-- vim.keymap.set('n', '<leader>xx', '<cmd>Example<CR>', { desc = 'Example' })",
        })
      end
    end
  end)
end, { desc = "Search or customize local keymaps" })
