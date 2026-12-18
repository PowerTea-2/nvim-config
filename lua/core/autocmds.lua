-- ── Autocmds ─────────────────────────────────────────────────────────────────

local group = vim.api.nvim_create_augroup("VoidCore", { clear = true })

---@param event string|string[]
---@param opts vim.api.keyset.create_autocmd
local function autocmd(event, opts)
	opts.group = group
	vim.api.nvim_create_autocmd(event, opts)
end

-- Flash yanked text
autocmd("TextYankPost", {
	callback = function()
		vim.hl.on_yank({ timeout = 150 })
	end,
})

-- Reopen files at the last cursor position (:h last-position-jump).
-- Waits for FileType so commit/rebase messages are skipped and explicit
-- jumps (telescope, LSP) still win.
autocmd("BufReadPost", {
	callback = function(ev)
		vim.api.nvim_create_autocmd("FileType", {
			buffer = ev.buf,
			once = true,
			callback = function()
				local ft = vim.bo[ev.buf].filetype
				if ft:find("commit") or ft:find("rebase") then
					return
				end
				local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
				if mark[1] > 1 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
					pcall(vim.api.nvim_win_set_cursor, 0, mark)
				end
			end,
		})
	end,
})

-- Keep splits equal when the terminal resizes
autocmd("VimResized", {
	callback = function()
		local tab = vim.api.nvim_get_current_tabpage()
		vim.cmd("tabdo wincmd =")
		vim.api.nvim_set_current_tabpage(tab)
	end,
})

-- Reload files changed outside of nvim
autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
	callback = function()
		if vim.o.buftype ~= "nofile" then
			vim.cmd("checktime")
		end
	end,
})

-- Create missing parent directories on write (skips URL-like buffers)
autocmd("BufWritePre", {
	callback = function(ev)
		if ev.match:match("^%w%w+:[\\/][\\/]") then
			return
		end
		local file = vim.uv.fs_realpath(ev.match) or ev.match
		vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
	end,
})

-- Close utility windows with q
autocmd("FileType", {
	pattern = { "help", "qf", "checkhealth", "lspinfo", "startuptime", "query", "dap-float", "gitsigns-blame" },
	callback = function(ev)
		vim.bo[ev.buf].buflisted = false
		vim.keymap.set("n", "q", function()
			if not pcall(vim.cmd.close) then
				vim.cmd.bdelete()
			end
		end, { buffer = ev.buf, silent = true, desc = "Close window" })
	end,
})

-- Prose: spell checking
autocmd("FileType", {
	pattern = { "markdown", "text", "gitcommit", "plaintex", "typst" },
	callback = function()
		vim.opt_local.spell = true
	end,
})

-- Terminals: no gutters
autocmd("TermOpen", {
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		vim.opt_local.signcolumn = "no"
	end,
})

-- Macro recording is invisible with cmdheight=0: repaint the statusline
autocmd({ "RecordingEnter", "RecordingLeave" }, {
	callback = function()
		vim.schedule(function()
			vim.cmd.redrawstatus()
		end)
	end,
})
