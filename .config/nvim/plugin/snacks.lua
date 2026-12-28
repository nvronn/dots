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

local snacks = require("snacks")

vim.keymap.set("n", "<leader>e", function()
	snacks.explorer()
end)
vim.keymap.set("n", "<leader>ff", function()
	snacks.picker.files()
end)
vim.keymap.set("n", "<leader>/", function()
	snacks.picker.buffers()
end)
vim.keymap.set("n", "<leader>fr", function()
	snacks.picker.recent()
end)
vim.keymap.set("n", "<leader>fd", function()
	snacks.picker.diagnostics()
end)
vim.keymap.set("n", "<leader>fh", function()
	snacks.picker.help()
end)
vim.keymap.set("n", "<leader>fm", function()
	snacks.picker.man()
end)
vim.keymap.set("n", "<leader>g/", function()
	snacks.picker.grep()
end)
vim.keymap.set("n", "<C-Space>", function()
	snacks.terminal.toggle()
end)
vim.keymap.set("t", "<C-Space>", function()
	snacks.terminal.toggle()
end)

vim.keymap.set("n", "<leader>ut", function()
	snacks.picker.colorschemes()
end)

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
	callback = function(ev)
		local map = function(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
		end

		map("n", "gd", function()
			snacks.picker.lsp_definitions()
		end)
		map("n", "gD", function()
			snacks.picker.lsp_declarations()
		end)
		map("n", "gr", function()
			snacks.picker.lsp_references()
		end)
		map("n", "gI", function()
			snacks.picker.lsp_implementations()
		end)
		map("n", "gy", function()
			snacks.picker.lsp_type_definitions()
		end)
		map("n", "<leader>ss", function()
			snacks.picker.lsp_symbols()
		end)
		map("n", "<leader>sS", function()
			snacks.picker.lsp_workspace_symbols()
		end)
		map("n", "<leader>sd", function()
			snacks.picker.diagnostics_buffer()
		end)
		map("n", "<leader>sD", function()
			snacks.picker.diagnostics()
		end)

		map("n", "gK", vim.lsp.buf.signature_help)
		map("n", "<leader>rn", vim.lsp.buf.rename)
		map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action)
		map("n", "<leader>cf", function()
			vim.lsp.buf.format({ async = true })
		end)

		map("n", "K", function()
			vim.lsp.buf.hover({ max_height = 40, max_width = 120 })
		end)

		map("n", "\\h", function()
			local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
			vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
		end)
	end,
})
