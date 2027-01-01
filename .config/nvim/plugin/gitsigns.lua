require("gitsigns").setup({
	on_attach = function(bufnr)
		local gitsigns = require("gitsigns")

		local function map(mode, l, r, desc)
			vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
		end

		-- Hunk Navigation
		map("n", "]c", function()
			if vim.wo.diff then
				vim.cmd.normal({ "]c", bang = true })
			else
				gitsigns.nav_hunk("next")
			end
		end, "Next Git Hunk")

		map("n", "[c", function()
			if vim.wo.diff then
				vim.cmd.normal({ "[c", bang = true })
			else
				gitsigns.nav_hunk("prev")
			end
		end, "Previous Git Hunk")

		-- Hunk Actions (<leader>h)
		map("n", "<leader>hs", gitsigns.stage_hunk, "Stage Hunk")
		map("n", "<leader>hr", gitsigns.reset_hunk, "Reset Hunk")
		map("n", "<leader>hp", gitsigns.preview_hunk, "Preview Hunk")
		map("n", "<leader>hi", gitsigns.preview_hunk_inline, "Preview Hunk Inline")
		map("n", "<leader>hb", function()
			gitsigns.blame_line({ full = true })
		end, "Blame Line")
		map("n", "<leader>hd", gitsigns.diffthis, "Diff This")

		-- Git Toggles (<leader>t)
		map("n", "<leader>tb", gitsigns.toggle_current_line_blame, "Toggle Line Blame")
		map("n", "<leader>tw", gitsigns.toggle_word_diff, "Toggle Word Diff")

		-- Text Object
		map({ "o", "x" }, "ih", gitsigns.select_hunk, "Select Git Hunk")
	end,
})
