require("mason").setup()
require("mason-lspconfig").setup()
require("mason-tool-installer").setup({
	ensure_installed = {
		"tree-sitter-cli",

		"lua_ls",
		"clangd",
		"gopls",
		"basedpyright",

		"stylua",
		"clang-format",
		"goimports",
		"ruff",
	},
})
