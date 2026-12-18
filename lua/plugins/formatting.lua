-- ── Formatting (conform.nvim) ─────────────────────────────────────────────────
-- Format on save; toggle globally with <leader>uf or per buffer with
-- `:let b:disable_autoformat = 1`.

local format_opts = { timeout_ms = 500, lsp_format = "fallback" }

return {
	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		cmd = "ConformInfo",
		keys = {
			{
				"<leader>lf",
				function()
					require("conform").format(vim.tbl_extend("force", format_opts, { async = false }))
				end,
				mode = { "n", "x" },
				desc = "Format buffer",
			},
		},
		---@module "conform"
		---@type conform.setupOpts
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				rust = { "rustfmt", lsp_format = "fallback" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				json = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				markdown = { "prettier" },
			},
			default_format_opts = { lsp_format = "fallback" },
			format_on_save = function(bufnr)
				if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
					return
				end
				return format_opts
			end,
		},
	},
}
