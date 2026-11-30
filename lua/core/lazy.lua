-- this is for lazy vim plugin
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath .. "/lua/lazy/init.lua") then
    if vim.env.INVERTED_OFFLINE == "1" then error("lazy.nvim is missing in offline mode") end
	if vim.fn.executable("git") ~= 1 then error("Git is required to bootstrap lazy.nvim") end
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		error("Failed to clone lazy.nvim: " .. out)
	end
end
vim.opt.rtp:prepend(lazypath)


require("lazy").setup({
	install = { missing = vim.env.INVERTED_OFFLINE ~= "1", colorscheme = { "shekai", "habamax" } },
	spec = {
		-- add LazyVim and import its plugins
		-- { "LazyVim/LazyVim" },
		-- import/override with your plugins
		{ import = "plugins"},
		{ import = "theme"},
        require("core.features").overrides(),
	},
	defaults = {
		-- By default, only LazyVim plugins will be lazy-loaded. Your custom plugins will load during startup.
		-- If you know what you're doing, you can set this to `true` to have all your custom plugins lazy-loaded by default.
		lazy = false,
		-- It's recommended to leave version=false for now, since a lot the plugin that support versioning,
		-- have outdated releases, which may break your Neovim install.
		version = false, -- always use the latest git commit
		-- version = "*", -- try installing the latest stable version for plugins that support semver
	},
	rocks = {
		enabled = false,
	},
	checker = {
		enabled = false, -- check for plugin updates periodically
		notify = false, -- notify on update
	}, -- automatically check for plugin updates
	performance = {
		rtp = {
			-- disable some rtp plugins
			disabled_plugins = {
				"gzip",
				"tarPlugin",
				"tohtml",
				"tutor",
				"zipPlugin",
			},

		},
	},
ui = {
    size = { width = 0.8, height = 0.5 },
    wrap = false,
    border = "rounded",
    title = " Plugin Manager ",
    title_pos = "center",
    icons = {
      cmd = " ",
      config = "🛠",
      event = " ",
      ft = "󰝰 ",
      init = "⚙ ",
      keys = "🗝 ",
      plugin = "󰚥 ",
      runtime = " ",
      require = " ",
      source = " ",
      start = " ",
      task = " ",
      lazy = "󰏖 ",
    },
  },
})
