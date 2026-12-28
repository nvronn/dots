local ts = require("nvim-treesitter")

local function enable(buf, lang)
	if not vim.api.nvim_buf_is_valid(buf) then
		return
	end
	if not pcall(vim.treesitter.start, buf, lang) then
		return
	end

	vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	for _, win in ipairs(vim.fn.win_findbuf(buf)) do
		vim.wo[win].foldmethod = "expr"
		vim.wo[win].foldexpr = "v:lua.vim.treesitter.foldexpr()"
	end
end

local pending = {}
local installed_cache = {}

local function is_installed(lang)
	if installed_cache[lang] then
		return true
	end
	if vim.tbl_contains(ts.get_installed(), lang) then
		installed_cache[lang] = true
		return true
	end
	return false
end

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserTreesitterAuto", { clear = true }),
	callback = function(args)
		local buf = args.buf
		local lang = vim.treesitter.language.get_lang(args.match)
		if not lang then
			return
		end

		if is_installed(lang) then
			enable(buf, lang)
			return
		end

		if not vim.tbl_contains(ts.get_available(), lang) then
			return
		end

		if pending[lang] then
			table.insert(pending[lang], buf)
			return
		end

		pending[lang] = { buf }
		local ok, task = pcall(ts.install, { lang })
		if not ok or not task then
			pending[lang] = nil
			return
		end

		task:await(function(err)
			local waiters = pending[lang] or {}
			pending[lang] = nil

			vim.schedule(function()
				if err then
					return
				end
				installed_cache[lang] = true
				for _, b in ipairs(waiters) do
					enable(b, lang)
				end
			end)
		end)
	end,
})
