-- ── Editing: surround, autopairs, multi-cursor ───────────────────────────────
-- (mini.ai / mini.move / mini.splitjoin are set up in plugins/ui.lua)

return {
	{
		"kylechui/nvim-surround",
		event = "VeryLazy",
		opts = {},
	},

	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = { check_ts = true },
	},

	{
		"mg979/vim-visual-multi",
		branch = "master",
		event = "VeryLazy",
		init = function()
			vim.g.VM_leader = "\\"
		end,
	},
}
