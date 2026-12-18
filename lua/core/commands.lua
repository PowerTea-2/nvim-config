-- ── Commands ─────────────────────────────────────────────────────────────────

vim.api.nvim_create_user_command("MkFile", function()
	local path = vim.fn.expand("%:p")
	if path == "" then
		vim.notify("No filename set — use  :file <path>  first.", vim.log.levels.ERROR)
		return
	end
	local dir = vim.fn.fnamemodify(path, ":h")
	if vim.fn.isdirectory(dir) == 0 then
		if vim.fn.mkdir(dir, "p") == 0 then
			vim.notify("Failed to create directory: " .. dir, vim.log.levels.ERROR)
			return
		end
		vim.notify("Created: " .. dir, vim.log.levels.INFO)
	end
	vim.cmd("write")
end, { desc = "Create missing parent directories and write file" })
