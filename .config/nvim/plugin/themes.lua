-- colorschemes
require("tokyonight").setup({
	styles = {
		comments = { italic = false },
		keywords = { italic = false },
	},
})

require("kanagawa").setup({
	compile = false,
	undercurl = true,
	commentStyle = { italic = false },
	functionStyle = {},
	keywordStyle = { italic = false },
	statementStyle = { bold = false },
	typeStyle = {},
	transparent = false,
	dimInactive = false,
	terminalColors = true,
	colors = {
		palette = {},
		theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
	},
	overrides = function(colors)
		return {}
	end,
	theme = "wave",
	background = {
		dark = "wave",
		light = "lotus",
	},
})

require("rose-pine").setup({
	variant = "auto",
	dark_variant = "main",
	dim_inactive_windows = false,
	extend_background_behind_borders = true,

	enable = {
		terminal = true,
		legacy_highlights = true,
		migrations = true,
	},

	styles = {
		bold = false,
		italic = false,
		transparency = false,
	},
})

vim.cmd("colorscheme tokyonight-night")
