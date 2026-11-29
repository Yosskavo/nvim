local M ={}

-- NOTE: i want custom highlight icons and also lets make new modes {command, shell, search, help} modes
-- NOTE: use notify or nui to output the messages error or some
-- NOTE: add the man and help using nui to help ppl in work




-- fg is the border/text color, bg is the background (use "NONE" for transparent)
function M.setup()
  require("noice").setup({
    lsp = {
      signature = { auto_open = { enabled = false } },
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        ["vim.lsp.util.stylize_markdown"] = true,
        ["cmp.entry.get_documentation"] = true,
      },
    },
	cmdline = {
		format = {
		  -- Change the icon for the standard ":" command
		  cmdline = { pattern = "^:", icon = " ", lang = "vim" },
		  -- Change the icon for search "/"
		  search_down = { kind = "search", pattern = "^/", icon = "  ", lang = "regex" },
		  -- Change the icon for search "?"
		  search_up = { kind = "search", pattern = "^%?", icon = "  ", lang = "regex" },
		  -- Change the icon for shell commands ":"
		  filter = { pattern = "^:%s*!", icon = " ", lang = "bash" },
		  -- Change the icon for help
		  help = { pattern = "^:%s*he?l?p?%s+", icon = "󰋖 ", lang = "vim" },
		  -- Change the icon for man
		  man = { pattern = "^:%s*Man%s+", icon = "󱌎 ", lang = "bash" },
		},
	  },
    messages = {
		-- NOTE: If you enable messages, then the cmdline is enabled automatically.
		-- This is a current Neovim limitation.
		enabled = true, -- enables the Noice messages UI
		view = "notify", -- default view for messages
		view_error = "notify", -- view for errors
		view_warn = "notify", -- view for warnings
		view_history = "messages", -- view for :messages
		view_search = "virtualtext", -- view for search count messages. Set to `false` to disable
    },
    views = {
      cmdline_popup = {
        position = {
          row = "10%",
          col = "50%",
        },
        size = {
          width = "80%",
          height = "auto",
        },
		border =
		{
          style = "rounded",
          padding = { 0, 1 },
		},
        win_options = {
          winhighlight = { Normal = "Normal", FloatBorder = "NoiceCmdlinePopupBorder" },
        },
      },
      popupmenu = {
        relative = "editor",
        position = {
          row = "25%",
          col = "50%",
        },
        size = {
          width = "80%",
          height = "30%",
        },
        border = {
          style = "rounded",
          padding = { 0, 1 },
        },
        win_options = {
          winhighlight = { Normal = "Normal", FloatBorder = "FloatBorder" },
        },
      },
    },
  })
end

return M
