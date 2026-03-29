-- Faster Lua module loading
pcall(vim.loader.enable)

-- Avoid netrw overhead
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1



vim.schedule(function()
	-- Preload telescope to make it instantly available
	require("telescope")
end)

vim.schedule(function()
	require("nvim-tree")
end)

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
local map = vim.keymap.set

map("n", "<leader>ff", function()
	require("telescope.builtin").find_files()
end, { desc = "Find files" })

map("n", "<leader>fg", function()
	require("telescope.builtin").live_grep()
end, { desc = "Search text" })

map("n", "<leader>fb", function()
	require("telescope.builtin").buffers()
end, { desc = "Find buffers" })

require("core.options")
require("core.keymaps")
require("core.autocmds")

require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},

	defaults = {
		lazy = true,
	},

	checker = {
		enabled = false,
		notify = false,
	},

	change_detection = {
		enabled = true,
		notify = false,
	},

	install = {
		missing = true,
		colorscheme = { "catppuccin" },
	},

	performance = {
		cache = {
			enabled = true,
		},
		rtp = {
			reset = true,
			disabled_plugins = {
				"gzip",
				"tarPlugin",
				"tohtml",
				"tutor",
				"zipPlugin",
				"netrwPlugin",
			},
		},
	},

	ui = {
		border = "single",
	},
})
