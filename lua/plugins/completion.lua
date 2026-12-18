-- ── Completion (blink.cmp) ────────────────────────────────────────────────────
-- blink also registers its LSP capabilities via vim.lsp.config("*") on load;
-- nvim-lspconfig depends on it so servers always start with them.

return {
	{
		"saghen/blink.cmp",
		version = "1.*",
		event = { "InsertEnter", "CmdlineEnter" },
		dependencies = { "rafamadriz/friendly-snippets" },
		---@module "blink.cmp"
		---@type blink.cmp.Config
		opts = {
			keymap = { preset = "default" },
			appearance = { nerd_font_variant = "mono" },
			completion = {
				accept = { auto_brackets = { enabled = false } },
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
					window = { border = "single" },
				},
				menu = {
					border = "single",
					draw = { treesitter = { "lsp" } },
				},
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
				-- lazydev only where it can answer: saves a require in every other buffer.
				per_filetype = {
					lua = { inherit_defaults = true, "lazydev" },
				},
				providers = {
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						score_offset = 100,
					},
				},
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
			signature = { enabled = true, window = { border = "single" } },
		},
		opts_extend = { "sources.default" },
	},
}
