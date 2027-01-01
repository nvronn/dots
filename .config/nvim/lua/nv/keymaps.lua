vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Search Highlight" })
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", { desc = "Save File" })
vim.keymap.set("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit Window" })

vim.keymap.set("n", "<C-t>", "<cmd>tabnew<CR>", { desc = "New Tab" })
vim.keymap.set("n", "<C-n>", "<cmd>tabnext<CR>", { desc = "Next Tab" })

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit Terminal Mode" })
vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w><C-h>", { desc = "Move Left Window" })
vim.keymap.set("t", "<C-j>", "<C-\\><C-n><C-w><C-j>", { desc = "Move Down Window" })
vim.keymap.set("t", "<C-k>", "<C-\\><C-n><C-w><C-k>", { desc = "Move Up Window" })
vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-w><C-l>", { desc = "Move Right Window" })

-- stylua: ignore start
vim.keymap.set("n", "<leader>e", function() require("snacks").explorer() end, { desc = "File Explorer" })
vim.keymap.set("n", "<leader>/", function() require("snacks").picker.buffers() end, { desc = "Open Buffers" })

-- Find (<leader>f)
vim.keymap.set("n", "<leader>ff", function() require("snacks").picker.files() end, { desc = "Find Files" })
vim.keymap.set("n", "<leader>fr", function() require("snacks").picker.recent() end, { desc = "Recent Files" })
vim.keymap.set("n", "<leader>fh", function() require("snacks").picker.help() end, { desc = "Help Pages" })
vim.keymap.set("n", "<leader>fm", function() require("snacks").picker.man() end, { desc = "Man Pages" })
vim.keymap.set("n", "<leader>fk", function() require("snacks").picker.keymaps() end, { desc = "Keymaps" })

-- Grep (<leader>g)
vim.keymap.set("n", "<leader>gg", function() require("snacks").picker.grep() end, { desc = "Live Grep" })
vim.keymap.set("n", "<leader>gw", function() require("snacks").picker.grep_word() end, { desc = "Grep Word Under Cursor" })

-- UI (<leader>u)
vim.keymap.set("n", "<leader>ut", function() require("snacks").picker.colorschemes() end, { desc = "Colorschemes" })

-- Terminal
vim.keymap.set({ "n", "t" }, "<C-Space>", function() require("snacks").terminal.toggle() end, { desc = "Toggle Terminal" })



vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
	callback = function(ev)
		local map = function(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
		end

		-- Goto Navigation
		map("n", "gd", function() require("snacks").picker.lsp_definitions() end, "Goto Definition")
		map("n", "gD", function() require("snacks").picker.lsp_declarations() end, "Goto Declaration")
		map("n", "gr", function() require("snacks").picker.lsp_references() end, "Goto References")
		map("n", "gI", function() require("snacks").picker.lsp_implementations() end, "Goto Implementation")
		map("n", "gy", function() require("snacks").picker.lsp_type_definitions() end, "Goto Type Definition")

		-- Hover & Signatures
		map("n", "K", function() vim.lsp.buf.hover({ max_height = 40, max_width = 120 }) end, "Hover Documentation")
		map("n", "gK", vim.lsp.buf.signature_help, "Signature Help")

		-- Code Actions (<leader>c)
		map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
		map("n", "<leader>cr", vim.lsp.buf.rename, "Rename Symbol")
		map("n", "L", vim.diagnostic.open_float, "Line Diagnostics")
		map({ "n", "v" }, "<leader>cf", function()
			require("conform").format({ async = true, lsp_format = "fallback" })
		end, "Format Buffer")

		-- Symbols & Diagnostics (<leader>s)
		map("n", "<leader>ss", function() require("snacks").picker.lsp_symbols() end, "Document Symbols")
		map("n", "<leader>sS", function() require("snacks").picker.lsp_workspace_symbols() end, "Workspace Symbols")
		map("n", "<leader>sd", function() require("snacks").picker.diagnostics_buffer() end, "Buffer Diagnostics")
		map("n", "<leader>sD", function() require("snacks").picker.diagnostics() end, "Workspace Diagnostics")

		-- Toggles (<leader>t)
		map("n", "\\h", function()
			local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
			vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
		end, "Toggle Inlay Hints")
	end,
})
-- stylua: ignore end
