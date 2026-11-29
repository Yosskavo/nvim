local M = {}



-- 1. Store your different header options here
local headers = {
	{
		"",
		"",
		"",
		"",
		"",
		"",
		"",
		"",
		"",
		"",
		"¿",
		"",
		"",
		"",
		"",
		"",
		"",
		"",
		"",
		"",
		"",
	},
  -- Header Option 1 (Your current logo)
  {
			" ",
			" ",
			"                   ▄                  ",
			"                ▟█▙                 ",
			"                 ▟███▙                ",
			"              ▟█████▙               ",
			"               ▟███████▙              ",
			"             ▔▀▜██████▙             ",
			"             ▟██▅▂▝▜█████▙            ",
			"          ▟█████████████▙           ",
			"           ▟███████████████▙          ",
			"        ▟█████████████████▙         ",
			"         ▟███████████████████▙        ",
			"      ▟█████████▛▀▀▜████████▙       ",
			"       ▟████████▛     ▜███████▙      ",
			"    ▟█████████         ████████▙     ",
			"     ▟██████████        █████▆▅▄▃▂    ",
			"  ▟██████████▛         ▜█████████▙   ",
			"   ▟██████▀▀▀             ▀ ▀██████▙  ",
			"▟███▀▘                      ▝▀███▙ ",
			" ▟▛▀                              ▀▜▙",
			" ",
			" ",
  },
-- Add this block to your headers table in dashboard.lua
  {
	[[]],
	[[]],
    [[⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣺⣿⣿⣿⣿⣿⣻⣿⣿⣿⣶⡄⠀⠀⠀⠀⠀⠀⠀]],
    [[⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⣷⡀⠀⠀⠀⠀⠀⠀]],
    [[⠀⠀⠀⠀⠀⠀⢀⣼⣿⣿⣿⣿⣿⣿⡟⢿⡿⣍⣼⣧⣷⣿⣷⣄⠀⠀⠀⠀⠀]],
    [[⠀⠀⠀⠀⠀⢀⢎⣹⣿⣍⡿⣿⣗⣾⢺⣾⣾⣿⣾⣿⣻⣟⣿⣯⣢⠀⠀⠀⠀]],
    [[⠀⠀⠀⠀⠀⠈⠙⢹⣿⣿⢿⡿⣿⡼⣶⣻⣿⣿⣿⣿⣿⣿⣿⡏⠏⠀⠀⠀⠀]],
    [[⠀⠀⠀⠀⠀⠀⠀⠀⠙⠻⣿⡉⠛⠗⠈⠁⠈⣿⣿⣿⣿⣿⡏⠁⠒⠀⠀⠀⠀]],
    [[⠀⠀⠀⠀⠀⠀⠀⢀⠄⠂⣿⣧⡀⠀⠀⠀⠀⢠⣿⣿⣿⠛⠀⠀⠀⠀⠀⠀⠀]],
    [[⠀⠀⠀⠀⠀⠀⠈⠀⠀⠘⣿⠿⣿⣦⡀⢀⣔⣻⠽⣿⣿⣶⠀⠀⠀⠀⠀⠀⠀]],
    [[⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡡⠬⢿⣿⡥⢽⣿⠿⠘⢉⠴⢿⣔⡀⠀⠀⠀⠀⠀]],
    [[⠀⠀⠀⠀⠀⠀⠀⠀⢀⠎⠀⠀⢀⠏⢰⠋⠉⢀⡉⢁⣴⣾⠍⠛⠉⠉⠐⠄⠀]],
    [[⠀⠀⠀⠀⠀⠀⠀⠀⣾⣗⢰⠁⡆⣠⣗⣂⡡⢁⣴⡿⠡⣴⡑⡄⠀⠀⠐⠘⡄]],
    [[⠠⠴⢾⠿⠷⠀⢀⣥⣿⡿⠃⡼⢹⢜⠲⣡⡴⡻⠊⡀⢆⣿⣷⡄⠀⠀⠀⣰⡇]],
    [[⠀⠀⠀⠀⢀⣰⣿⡩⠋⠀⡰⠠⣊⣱⢞⠕⠈⠀⠀⠈⢸⣿⣿⣷⠀⠀⢀⣿⡇]],
    [[⠀⠀⠀⠀⢸⣿⡟⠀⠀⠈⠈⠐⠒⠈⠀⠀⠀⡀⠸⠀⣸⣿⣿⣿⢠⡄⣾⣿⠁]],
    [[⠀⠀⠀⢀⢾⠨⣿⣦⣄⣀⣀⣀⣀⠀⠀⠈⠀⠀⠂⣤⣿⣿⣿⣿⣶⣧⠟⠁⠀]],
    [[⠀⠀⣰⡟⠀⠑⢮⣻⣿⣿⣿⣿⣿⣿⣷⣶⣶⣾⣾⣿⣿⣿⠿⣿⡿⠃⠀⠀⠀]],
    [[⠀⠠⣿⣿⣤⡀⠀⡿⣝⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠏⠠⡟⠁⠀⠀⠀⠀]],
	[[]],
	[[]],
  },
-- -- Add this block to your headers table in dashboard.lua
--   {
--     [[░▒▓███████▓▒░       ░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░      ░▒▓██████████████▓▒░  ]],
--     [[░▒▓█▓▒░░▒▓█▓▒░       ░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░ ]],
--     [[░▒▓█▓▒░░▒▓█▓▒░        ░▒▓█▓▒▒▓█▓▒░       ░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░ ]],
--     [[░▒▓█▓▒░░▒▓█▓▒░        ░▒▓█▓▒▒▓█▓▒░       ░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░ ]],
--     [[░▒▓█▓▒░░▒▓█▓▒░         ░▒▓█▓▓█▓▒░        ░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░ ]],
--     [[░▒▓█▓▒░░▒▓█▓▒░         ░▒▓█▓▓█▓▒░        ░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░ ]],
--     [[░▒▓█▓▒░░▒▓█▓▒░          ░▒▓██▓▒░         ░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░ ]],
--   },
	{

		" ",
		" ",
		" ",
		" ",
		[[                                                                       ]],
		[[  ██████   █████                   █████   █████  ███                  ]],
		[[ ░░██████ ░░███                   ░░███   ░░███  ░░░                   ]],
		[[  ░███░███ ░███   ██████   ██████  ░███    ░███  ████  █████████████   ]],
		[[  ░███░░███░███  ███░░███ ███░░███ ░███    ░███ ░░███ ░░███░░███░░███  ]],
		[[  ░███ ░░██████ ░███████ ░███ ░███ ░░███   ███   ░███  ░███ ░███ ░███  ]],
		[[  ░███  ░░█████ ░███░░░  ░███ ░███  ░░░█████░    ░███  ░███ ░███ ░███  ]],
		[[  █████  ░░█████░░██████ ░░██████     ░░███      █████ █████░███ █████ ]],
		[[ ░░░░░    ░░░░░  ░░░░░░   ░░░░░░       ░░░      ░░░░░ ░░░░░ ░░░ ░░░░░  ]],
		[[                                                                       ]],
		" ",
		" ",
		" ",
		" ",
	},
}

function M.setup()
    local candidates = {}
    for _, header in ipairs(headers) do
        local widest = 0
        for _, line in ipairs(header) do
            widest = math.max(widest, vim.fn.strdisplaywidth(line))
        end
        if widest > 2 and widest <= vim.o.columns - 4 and #header + 16 <= vim.o.lines then
            candidates[#candidates + 1] = header
        end
    end
    local chosen_header = #candidates > 0 and candidates[math.random(#candidates)]
        or { "", "Inverted-Nvim", "" }

    require("dashboard").setup({
            theme = "doom",
            shortcut_type = "letter",
            shuffle_letter = false,
            change_to_vcs_root = true,
            preview = {},
            config = {
                -- 4. Inject the randomized header here
                header = chosen_header, 
                center = {
                    {
                        icon = '󰝒  ',
                        desc = 'New File           ',
                        key = 'n',
                        key_format = ' [%s]',
                        action = 'enew',
                    },
                    {
                        icon = '󰏖  ',
                        desc = 'Lazy           ',
                        key = 'l',
                        key_format = ' [%s]',
                        action = 'Lazy',
                    },
                    {
                        icon = '󰱼  ',
                        desc = 'Find Files           ',
                        key = 'f',
                        key_format = ' [%s]',
                        action = 'Telescope find_files',
                    },
                    {
                        icon = '  ',
                        desc = 'Projects             ',
                        key = 's',
                        key_format = ' [%s]',
                        action = 'SearchGitProjects',
                    },
                    {
                        icon = "  ",
                        desc = "Lazy Git     ",
                        key = 'g',
                        key_format = " [%s]",
                        action = "LazyGit",
                    },
                    {
                        icon = '  ',
                        desc = 'New Project           ',
                        key = 'p',
                        key_format = ' [%s]',
                        action = 'NewProject',
                    },
                    {
                        icon = '  ',
                        desc = 'Configuration        ',
                        key = 'c',
                        key_format = ' [%s]',
                        action = function()
                            require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
                        end,
                    },
					{
						icon = '󰚰  ',
						desc = 'Update config         ',
						key = 'i',
						key_format = ' [%s]',
						action = 'InvertedUpdate',
					},
					{
						icon = '󱂷  ',
						desc = 'About                ',
						key = 'a',
						key_format = ' [%s]',
						action = function()
                            vim.cmd.edit(vim.fn.fnameescape(vim.fn.stdpath("config") .. "/README.md"))
                        end,
					},
                    {
                        icon = '  ',
                        desc = 'Quit           ',
                        key = 'q',
                        key_format = ' [%s]',
                        action = 'q',
                    },
                },
                footer = function()
                    local current_theme = vim.g.colors_name or "default"
                    return {
                        "You can change theme by <A-t>",
                        " ", -- Adds a clean blank line separator
                        "  " .. os.date("%A, %B %d, %Y — %I:%M %p"),
                        "󰏘  current theme : " .. current_theme,
                    }
                end,
		}
    })
end

return M
