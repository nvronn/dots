-- colorschemes
require("tokyonight").setup()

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

vim.cmd("colorscheme rose-pine")

-- mini essentials
require("mini.pairs").setup()
require("mini.surround").setup()
require("mini.cursorword").setup()
require("mini.basics").setup({
	options = { basic = true },
	autocommands = { basic = true },
	mappings = { basic = true, windows = true },
	silent = true,
})

require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons()

local gen_loader = require("mini.snippets").gen_loader
require("mini.snippets").setup({
	snippets = {
		gen_loader.from_file("~/.config/nvim/snippets/global.json"),
		gen_loader.from_lang(),
	},
})
