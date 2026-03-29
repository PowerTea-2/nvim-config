return {
	{
		"nvimtools/none-ls.nvim",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local null_ls = require("null-ls")
			local sources = {}

			-- Only add stylua if installed
			if vim.fn.executable("stylua") == 1 then
				table.insert(sources, null_ls.builtins.formatting.stylua)
			end

			-- Only add prettier if installed
			if vim.fn.executable("prettier") == 1 then
				table.insert(sources, null_ls.builtins.formatting.prettier)
			end

			null_ls.setup({
				sources = sources,
			})
		end,
	},
}
