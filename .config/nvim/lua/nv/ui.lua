require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = "msg",
		pager = {
			height = 0.8,
		},
	},
})

vim.diagnostic.config({
	severity_sort = true,
	update_in_insert = false,
	underline = true,

	virtual_text = {
		spacing = 2,
		source = "if_many",
	},

	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.HINT] = " ",
			[vim.diagnostic.severity.INFO] = " ",
		},
	},

	float = {
		border = "rounded",
		source = true,
	},
})
