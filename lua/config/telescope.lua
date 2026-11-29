local M = {}

function M.setup()

-- local function hard_mode_hint(key, alternative)
--   return function()
--     -- This triggers your Noice popup without moving the cursor
--     vim.notify(" 󰰍  Use '" .. alternative .. "' instead of " .. key, vim.log.levels.WARN, { title = "Discipline" })
--   end
-- end

require('telescope').setup{
    defaults = {
		-- path_display = function()
		-- 	local utils = require("telescope.utils")
		-- 	local tail = utils.path_tail(path)
		-- 	local dir = path:gsub(tail .. "$", "")
		-- 	-- Strip the extension from the filename
		-- 	-- The regex `^(.+)%.[^%.]+$` ensures dotfiles like `.gitignore` remain untouched
		-- 	local name_no_ext = tail:match("^(.+)%.[^%.]+$") or tail
		-- 	-- Format the output. 
		-- 	-- Example: "main (src/)" instead of "src/main.cpp"
		-- 	if dir == "" then
		-- 	  return name_no_ext
		-- 	else
		-- 	  return string.format("%s (%s)", name_no_ext, dir)
		-- 	end
		-- end,
        file_ignore_patterns = { "%.o$", "%.a$", "%.out$", "%.pyc$", "^__pycache__/", "^%.git/" },
        selection_caret = "   ",
        entry_prefix = " ",
        sorting_strategy = "ascending",
        layout_config = {
              horizontal = {
                prompt_position = "top",
                preview_width = 0.55,
              },
            width = 0.87,
              height = 0.80,
        },
        mappings = {
            n =
			{
				["q"] = require("telescope.actions").close,
				-- ["<Up>"]    = hard_mode_hint("<Up>", "k"),
				-- ["<Down>"]  = hard_mode_hint("<Down>", "j"),
				-- ["<Left>"]  = hard_mode_hint("<Left>", "h"),
				-- ["<Right>"] = hard_mode_hint("<Right>", "l"),
			},

            i =
			{
				["<C-h>"] = "which_key",
				-- ["<Up>"]    = hard_mode_hint("<Up>", "Esc then k"),
				-- ["<Down>"]  = hard_mode_hint("<Down>", "Esc then j"),
				-- ["<Left>"]  = hard_mode_hint("<Left>", "Esc then l"),
				-- ["<Right>"] = hard_mode_hint("<Right>", "Esc then h"),
			},

        },
    },
    pickers = {
        find_files = {
			find_command = vim.fn.executable("rg") == 1 and { "rg", "--files", "--color", "never", "--hidden", "-g", "!.git" } or nil,
            prompt_prefix = " 󰈞 ",
            prompt_title = "search for a file",
            default_text = "",
			no_ignore = false,
        },
        live_grep = {
            prompt_prefix = " 󱁊 ",
            prompt_title = "search for a word",
            default_text = "",
        },
    },
    extensions = {
      live_grep_args = {
        auto_quoting = true,
      },
      project = {
        base_dirs = {
          { path = "~", max_depth = 5 },
        },
        hidden_files = true,
        theme = "dropdown",
        order_by = "recent",
        search_by = "title",
      },
    },
}

end

return M
