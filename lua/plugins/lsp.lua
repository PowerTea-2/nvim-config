-- ── LSP ──────────────────────────────────────────────────────────────────────
-- Servers use the native vim.lsp.config/enable API (0.11+). Keymaps,
-- diagnostics and inlay hints live in core/lsp.lua. mason-lspconfig also
-- auto-enables any other server installed through :Mason.

local servers = { "lua_ls", "rust_analyzer" }

return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"saghen/blink.cmp",
		},
		config = function()
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						completion = { callSnippet = "Replace" },
						diagnostics = { globals = { "vim" } },
						hint = { enable = true, arrayIndex = "Disable", setType = true },
						workspace = { checkThirdParty = false },
						telemetry = { enable = false },
					},
				},
			})

			vim.lsp.enable(servers)

			-- mason-lspconfig pulls in Mason's installer (~10ms) to check
			-- ensure_installed: run it after the first screen when starting with a file.
			local function mason_lspconfig()
				require("mason-lspconfig").setup({ ensure_installed = servers })
			end
			if vim.v.vim_did_enter == 1 then
				mason_lspconfig()
			else
				vim.api.nvim_create_autocmd("VimEnter", {
					once = true,
					callback = function()
						vim.schedule(mason_lspconfig)
					end,
				})
			end
		end,
	},

	{
		"mason-org/mason.nvim",
		cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonLog" },
		build = ":MasonUpdate",
		opts = { ui = { border = "single" } },
	},

	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				{ path = "snacks.nvim", words = { "Snacks" } },
			},
		},
	},
}
