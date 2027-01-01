local gh = function(repo)
	return "https://github.com/" .. repo
end

vim.pack.add({
	{ src = gh("folke/tokyonight.nvim") },
	{ src = gh("rebelot/kanagawa.nvim") },
	{ src = gh("rose-pine/neovim"), name = "rose-pine" },

	{ src = gh("folke/snacks.nvim") },
	{ src = gh("nvim-mini/mini.nvim") },
	{ src = gh("folke/which-key.nvim") },
	{ src = gh("lewis6991/gitsigns.nvim") },
	{ src = gh("nvim-lualine/lualine.nvim") },
	{ src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },

	{ src = gh("neovim/nvim-lspconfig") },
	{ src = gh("mason-org/mason.nvim") },
	{ src = gh("mason-org/mason-lspconfig.nvim") },
	{ src = gh("whoIsSethDaniel/mason-tool-installer.nvim") },

	{ src = gh("stevearc/conform.nvim") },
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },
})
