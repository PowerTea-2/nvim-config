return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
		},
		config = function()
			local lspconfig = require("lspconfig")
			local mason = require("mason")
			local mason_lsp = require("mason-lspconfig")

			-- Setup Mason
			mason.setup()

			-- Ensure LSP servers are installed
			mason_lsp.setup({
				ensure_installed = { "rust_analyzer" },
			})

			-- Setup each server
			local border_opts = { border = "single" }
			local on_attach = function(client, bufnr)
				-- Add keymaps for LSP inside on_attach
				local opts = { buffer = bufnr, silent = true }
				vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "LSP hover" }))
				vim.keymap.set(
					"n",
					"gd",
					vim.lsp.buf.definition,
					vim.tbl_extend("force", opts, { desc = "Go to definition" })
				)
				vim.keymap.set(
					"n",
					"gr",
					vim.lsp.buf.references,
					vim.tbl_extend("force", opts, { desc = "References" })
				)
				vim.keymap.set(
					"n",
					"gi",
					vim.lsp.buf.implementation,
					vim.tbl_extend("force", opts, { desc = "Implementation" })
				)
				vim.keymap.set(
					"n",
					"<leader>rn",
					vim.lsp.buf.rename,
					vim.tbl_extend("force", opts, { desc = "Rename symbol" })
				)
				vim.keymap.set(
					"n",
					"<leader>ca",
					vim.lsp.buf.code_action,
					vim.tbl_extend("force", opts, { desc = "Code action" })
				)
				vim.keymap.set(
					"n",
					"<leader>ld",
					vim.diagnostic.open_float,
					vim.tbl_extend("force", opts, { desc = "Line diagnostics" })
				)
			end

			-- Instead of setup_handlers (deprecated), loop over installed servers:
			local servers = mason_lsp.get_installed_servers()
			for _, server in ipairs(servers) do
				lspconfig[server].setup({
					on_attach = on_attach,
					handlers = {
						["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, border_opts),
						["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers.signature_help, border_opts),
					},
				})
			end
		end,
	},
}
