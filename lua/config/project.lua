local M = {}

function M.setup()
	require("project").setup({
		manual_mode = false,
		patterns = {
        ".git",
        "_darcs",
        ".hg",
        ".bzr",
        ".svn",
        "Makefile",    -- Essential for 42 projects like cub3d
        "package.json",
        "CMakeLists.txt"
      },
	  history = { save_dir = vim.fn.stdpath("data") }
	})
end

return M
