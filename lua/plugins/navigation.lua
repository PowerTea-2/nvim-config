return {
	-- NvimTree
	{
		"nvim-tree/nvim-tree.lua",
		cmd = { "NvimTreeToggle", "NvimTreeFocus" },
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("nvim-tree").setup({
				view = { width = 34, side = "left", preserve_window_proportions = true },
				renderer = { group_empty = true, highlight_git = true, highlight_opened_files = "name" },
				filters = { dotfiles = false },
				git = { enable = true },
				actions = { open_file = { quit_on_open = false } },
			})
			vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
		end,
	},

	-- Telescope
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		lazy = false, -- Load immediately
		config = function()
			require("telescope").setup({
				defaults = {
					prompt_prefix = "❯ ",
					selection_caret = "❯ ",
					borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
					sorting_strategy = "ascending",
					layout_config = { prompt_position = "top" },
				},
			})

			-- Telescope keymaps
			local map = vim.keymap.set
			map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
			map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Search text" })
			map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Find buffers" })
		end,
	},

	-- Spectre (Search & Replace)
	{
		"nvim-pack/nvim-spectre",
		cmd = { "Spectre" },
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("spectre").setup()
			vim.keymap.set("n", "<leader>S", '<cmd>lua require("spectre").toggle()<CR>', { desc = "Toggle Spectre" })
			vim.keymap.set(
				"n",
				"<leader>sw",
				'<cmd>lua require("spectre").open_visual({select_word=true})<CR>',
				{ desc = "Search current word" }
			)
		end,
	},

	-- Flash (jump motions)
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		config = function()
			require("flash").setup({ modes = { search = { enabled = true } } })
			vim.keymap.set({ "n", "x", "o" }, "<leader>j", function()
				require("flash").jump()
			end, { desc = "Flash jump" })
		end,
	},
}
