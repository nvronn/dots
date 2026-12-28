require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = "msg",
	},
})

vim.diagnostic.config({
	virtual_text = true,
})
