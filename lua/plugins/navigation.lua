-- ── Navigation: nvim-tree, telescope, spectre, flash ─────────────────────────

local function builtin(name, opts)
	return function()
		require("telescope.builtin")[name](opts)
	end
end

-- ripgrep flags shared by every picker: hidden + ignored files, never .git/
local rg_files = { "rg", "--files", "--color", "never", "--glob", "!**/.git/*" }
local rg_args = function()
	return { "--hidden", "--no-ignore", "--glob", "!**/.git/*" }
end

return {
	--------------------------------------------------------------------------
	-- File explorer
	--------------------------------------------------------------------------
	{
		"nvim-tree/nvim-tree.lua",
		cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeFindFile", "NvimTreeOpen" },
		keys = {
			{ "<leader>e", "<Cmd>NvimTreeToggle<CR>", desc = "Toggle file explorer" },
		},
		init = function()
			-- `nvim <dir>`: netrw is off, so let nvim-tree take the directory buffer
			local arg = vim.fn.argv(0)
			if vim.fn.argc(-1) == 1 and type(arg) == "string" and vim.fn.isdirectory(arg) == 1 then
				require("lazy").load({ plugins = { "nvim-tree.lua" } })
			end
		end,
		opts = {
			sync_root_with_cwd = true,
			update_focused_file = { enable = true },
			view = { width = 34, side = "left", preserve_window_proportions = true },
			renderer = {
				group_empty = true,
				highlight_git = "name",
				highlight_opened_files = "name",
				indent_markers = { enable = true },
			},
			filters = { dotfiles = false },
			git = { enable = true },
			actions = { open_file = { quit_on_open = false } },
		},
	},

	--------------------------------------------------------------------------
	-- Telescope
	--------------------------------------------------------------------------
	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
				cond = vim.fn.executable("make") == 1,
			},
		},
		keys = {
			{ "<leader>ff", builtin("find_files"), desc = "Find files" },
			{ "<leader>fg", builtin("live_grep"), desc = "Search text" },
			{ "<leader>fb", builtin("buffers"), desc = "Find buffers" },
			{
				"<leader>fa",
				function()
					require("telescope.builtin").find_files({ cwd = vim.uv.os_homedir() })
				end,
				desc = "Find files (home)",
			},
			{ "<leader>fn", builtin("find_files", { cwd = "/etc/nixos" }), desc = "Find Nix configs" },
			{ "<leader>fc", builtin("find_files", { cwd = vim.fn.stdpath("config") }), desc = "Find config files" },
			{ "<leader>fr", builtin("oldfiles"), desc = "Recent files" },
			{ "<leader>fw", builtin("grep_string"), mode = { "n", "x" }, desc = "Search word / selection" },
			{ "<leader>f/", builtin("current_buffer_fuzzy_find"), desc = "Search in buffer" },
			{ "<leader>fs", builtin("lsp_document_symbols"), desc = "Document symbols" },
			{ "<leader>fd", builtin("diagnostics"), desc = "Diagnostics" },
			{ "<leader>fh", builtin("help_tags"), desc = "Help pages" },
			{ "<leader>fk", builtin("keymaps"), desc = "Keymaps" },
			{ "<leader>fR", builtin("resume"), desc = "Resume last picker" },
		},
		opts = {
			defaults = {
				prompt_prefix = "❯ ",
				selection_caret = "❯ ",
				borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
				sorting_strategy = "ascending",
				layout_config = { prompt_position = "top" },
				path_display = { "filename_first" },
			},
			pickers = {
				find_files = {
					hidden = true,
					no_ignore = true,
					find_command = function()
						return vim.deepcopy(rg_files)
					end,
				},
				live_grep = { additional_args = rg_args },
				grep_string = { additional_args = rg_args },
				buffers = { sort_mru = true, ignore_current_buffer = true },
			},
		},
		config = function(_, opts)
			local telescope = require("telescope")
			telescope.setup(opts)
			pcall(telescope.load_extension, "fzf")
		end,
	},

	--------------------------------------------------------------------------
	-- Project-wide search & replace
	--------------------------------------------------------------------------
	{
		"nvim-pack/nvim-spectre",
		cmd = "Spectre",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
		keys = {
			{
				"<leader>S",
				function()
					require("spectre").toggle()
				end,
				desc = "Toggle Spectre",
			},
			{
				"<leader>sw",
				function()
					require("spectre").open_visual({ select_word = true })
				end,
				desc = "Search current word",
			},
			{
				"<leader>sw",
				function()
					require("spectre").open_visual()
				end,
				mode = "x",
				desc = "Search selection",
			},
			{
				"<leader>sf",
				function()
					require("spectre").open_file_search({ select_word = true })
				end,
				desc = "Search word in file",
			},
		},
	},

	--------------------------------------------------------------------------
	-- Flash
	--------------------------------------------------------------------------
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = { modes = { search = { enabled = true } } },
		keys = {
			{
				"<leader>j",
				function()
					require("flash").jump()
				end,
				mode = { "n", "x", "o" },
				desc = "Flash jump",
			},
		},
	},
}
