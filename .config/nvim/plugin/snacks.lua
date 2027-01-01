require("snacks").setup({
	bigfile = { enabled = true },
	notifier = { enabled = true },
	input = { enabled = true },
	explorer = { enabled = true },
	picker = {
		enabled = true,
		sources = {
			explorer = {
				layout = {
					layout = {
						position = "right",
						width = 30,
					},
				},
			},
		},
	},
	indent = {
		enabled = true,
		indent = {
			char = "▏",
		},
		scope = {
			char = "▏",
		},
	},

	statuscolumn = {
		enabled = true,
		left = { "mark", "sign" },
		right = { "fold", "git" },
		folds = {
			open = true,
		},
	},
})
