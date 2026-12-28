require("conform").setup({
	formatters_by_ft = {
		c = { "clang-format" },
		cpp = { "clang-format" },
		go = { "goimports" },
		lua = { "stylua" },
		python = {
			"ruff_fix",
			"ruff_format",
			"ruff_organize_imports",
		},
	},

	-- formatters = {
	-- 	["clang-format"] = {
	-- 		prepend_args = {
	-- 			"--style={"
	-- 				.. "BasedOnStyle: LLVM,"
	-- 				.. "IndentWidth: 4,"
	-- 				.. "AllowShortFunctionsOnASingleLine: false,"
	-- 				.. "AllowShortBlocksOnASingleLine: false"
	-- 				.. "}",
	-- 		},
	-- 	},
	-- },

	default_format_opts = {
		timeout_ms = 3000,
		async = false,
		quiet = false,
		lsp_format = "fallback",
	},

	format_on_save = function(bufnr)
		if vim.b[bufnr].disable_autoformat then
			return
		end
		return {
			timeout_ms = 500,
			lsp_fallback = true,
		}
	end,
})
