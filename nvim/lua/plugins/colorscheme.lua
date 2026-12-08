return {
	{
		"olimorris/onedarkpro.nvim",
		priority = 1000,
		opts = {
			colors = {
				-- Match the iTerm one-light background and text.
				onelight = { bg = "#F8F8F8", fg = "#2A2B33" },
			},
		},
	},
	-- Keep a single colorscheme installed.
	{ "folke/tokyonight.nvim", enabled = false },
	{ "catppuccin/nvim", name = "catppuccin", enabled = false },
}
