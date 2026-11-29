local M = {}

function M.setup()
	require("notify").setup(
	{
		stages = "slide",
		timeout = 3000,
        background_colour = "#0f111a",
		icons =
		{
			ERROR = " ",
			WARN  = " ",
			INFO  = " ",
			DEBUG = " ",
			TRACE = "✎ ",
		},
	})
end

return M
