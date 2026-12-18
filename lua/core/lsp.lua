-- ── Diagnostics & LSP keymaps ────────────────────────────────────────────────
-- Servers are configured/enabled in lua/plugins/lsp.lua.
-- <leader>lf (format) lives in lua/plugins/formatting.lua and works in any buffer.

local severity = vim.diagnostic.severity

vim.diagnostic.config({
	severity_sort = true,
	virtual_text = { prefix = "❯", spacing = 4, source = "if_many" },
	signs = {
		text = {
			[severity.ERROR] = "󰅚",
			[severity.WARN] = "󰀪",
			[severity.INFO] = "󰋽",
			[severity.HINT] = "󰌶",
		},
	},
	underline = true,
	update_in_insert = false,
	float = { border = "single", source = "if_many" },
	-- ]d / [d also show the diagnostic under the cursor
	jump = {
		on_jump = function(diagnostic, bufnr)
			if diagnostic then
				vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
			end
		end,
	},
})

-- Works with any diagnostic source, not only LSP
vim.keymap.set("n", "<leader>ld", function()
	vim.diagnostic.open_float()
end, { desc = "Line diagnostics" })

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("VoidLspAttach", { clear = true }),
	callback = function(ev)
		local bufnr = ev.buf

		---@param lhs string
		---@param rhs function
		---@param desc string
		---@param extra? vim.keymap.set.Opts
		local function map(lhs, rhs, desc, extra)
			local opts = vim.tbl_extend("force", { buffer = bufnr, silent = true, desc = desc }, extra or {})
			vim.keymap.set("n", lhs, rhs, opts)
		end

		-- Late-bound so UI overrides (noice) always apply.
		map("K", function()
			vim.lsp.buf.hover()
		end, "LSP hover")
		map("gd", function()
			vim.lsp.buf.definition()
		end, "Go to definition")
		map("gD", function()
			vim.lsp.buf.declaration()
		end, "Go to declaration")
		map("gy", function()
			vim.lsp.buf.type_definition()
		end, "Go to type definition")
		-- nowait: fire instantly instead of waiting for the builtin gr* maps
		map("gr", function()
			vim.lsp.buf.references()
		end, "References", { nowait = true })
		map("gi", function()
			vim.lsp.buf.implementation()
		end, "Implementation")
		map("<leader>rn", function()
			vim.lsp.buf.rename()
		end, "Rename symbol")
		map("<leader>ca", function()
			vim.lsp.buf.code_action()
		end, "Code action")

		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/inlayHint", bufnr) then
			vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
		end
	end,
})
