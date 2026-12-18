-- ── Task runner (overseer.nvim) ───────────────────────────────────────────────

return {
	{
		"stevearc/overseer.nvim",
		cmd = { "OverseerRun", "OverseerToggle", "OverseerOpen", "OverseerShell" },
		keys = {
			{ "<leader>rr", "<Cmd>OverseerRun<CR>", desc = "Run task" },
			{ "<leader>rt", "<Cmd>OverseerToggle<CR>", desc = "Toggle task list" },
		},
		---@module "overseer"
		---@type overseer.SetupOpts
		opts = {
			task_list = { direction = "bottom" },
		},
	},
}
