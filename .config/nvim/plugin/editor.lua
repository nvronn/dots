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

-- whichkey
require("which-key").setup({
	preset = "helix",
	spec = {
		{ "<leader>c", group = "Code / LSP", mode = { "n", "v" } },
		{ "<leader>f", group = "Find (Files)" },
		{ "<leader>g", group = "Grep / Search" },
		{ "<leader>h", group = "Git Hunks", mode = { "n", "v" } },
		{ "<leader>s", group = "Symbols & Diagnostics" },
		{ "<leader>t", group = "Toggle" },
		{ "<leader>u", group = "UI / Appearance" },
	},
})
