-- ── Git ──────────────────────────────────────────────────────────────────────
-- LazyGit (<leader>gl) lives in the snacks spec.

return {
	{
		"lewis6991/gitsigns.nvim",
		event = "VeryLazy", -- attaches to already-open buffers on setup; keeps ~6ms off the first screen
		opts = {
			signs = {
				add = { text = "▎" },
				change = { text = "▎" },
				delete = { text = "▎" },
				topdelete = { text = "▔" },
				changedelete = { text = "~" },
			},
			current_line_blame = true,
			current_line_blame_opts = { delay = 300 },
			on_attach = function(bufnr)
				local gs = require("gitsigns")
				local function map(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
				end

				map("n", "]h", function()
					gs.nav_hunk("next")
				end, "Next hunk")
				map("n", "[h", function()
					gs.nav_hunk("prev")
				end, "Previous hunk")
				map({ "n", "x" }, "<leader>gs", ":Gitsigns stage_hunk<CR>", "Stage hunk")
				map({ "n", "x" }, "<leader>gr", ":Gitsigns reset_hunk<CR>", "Reset hunk")
				map("n", "<leader>gS", gs.stage_buffer, "Stage buffer")
				map("n", "<leader>gR", gs.reset_buffer, "Reset buffer")
				map("n", "<leader>gp", gs.preview_hunk_inline, "Preview hunk")
				map("n", "<leader>gb", function()
					gs.blame_line({ full = true })
				end, "Blame line")
				map("n", "<leader>gB", gs.blame, "Blame buffer")
				map("n", "<leader>gd", gs.diffthis, "Diff against index")
				map({ "o", "x" }, "ih", gs.select_hunk, "Inside hunk")
			end,
		},
	},
}
