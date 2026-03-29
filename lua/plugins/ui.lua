return {
	{
		"stevearc/dressing.nvim",
		event = "UIEnter",
		config = function()
			require("dressing").setup({
				input = {
					border = "single",
				},
				select = {
					backend = { "telescope", "builtin" },
				},
			})
		end,
	},

	{
		"rcarriga/nvim-notify",
		event = "UIEnter",
		config = function()
			vim.notify = require("notify")
			require("notify").setup({
				background_colour = "#1e1e2e",
				stages = "fade",
				timeout = 2500,
			})
		end,
	},

	{
		"folke/noice.nvim",
		event = "UIEnter",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		config = function()
			require("noice").setup({
				lsp = {
					progress = { enabled = true },
					override = {
						["vim.lsp.util.convert_input_to_markdown_lines"] = true,
						["vim.lsp.util.stylize_markdown"] = true,
					},
				},
				presets = {
					bottom_search = true,
					command_palette = true,
					long_message_to_split = true,
					inc_rename = true,
					lsp_doc_border = true,
				},
			})
		end,
	},

	{
		"folke/which-key.nvim",
		event = "UIEnter",
		config = function()
			require("which-key").setup({
				win = {
					border = "single",
				},
				spec = {
					{ "<leader>f", group = "files" },
					{ "<leader>g", group = "git" },
					{ "<leader>l", group = "lsp" },
					{ "<leader>d", group = "debug" },
					{ "<leader>x", group = "diagnostics" },
					{ "<leader>r", group = "run" },
					{ "<leader>s", group = "search" },
				},
			})
		end,
	},

	{

		"nvim-lualine/lualine.nvim",
		dependencies = { "catppuccin/nvim" },
		lazy = false, -- load instantly
		priority = 1000,
		config = function()
			theme = "catppuccin"
			require("lualine").setup({
				options = {
					icons_enabled = true,
					theme = "catppuccin",
					component_separators = { left = "|", right = "|" },
					section_separators = { left = "", right = "" },
				},
				sections = {
					lualine_a = { "mode" },
					lualine_b = { "filename" },
					lualine_c = { "" },
					lualine_x = { "filetype" },
					lualine_y = { "progress" },
					lualine_z = { "location" },
				},
			})
		end,
	},
	{
		"goolord/alpha-nvim",
		event = "VimEnter",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			if vim.fn.argc() > 0 then
				return
			end

			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")

			dashboard.section.header.val = {
				"███╗   ██╗███████╗██████╗ ██╗   ██╗",
				"████╗  ██║██╔════╝██╔══██╗██║   ██║",
				"██╔██╗ ██║█████╗  ██████╔╝██║   ██║",
				"██║╚██╗██║██╔══╝  ██╔══██╗██║   ██║",
				"██║ ╚████║███████╗██║  ██║╚██████╔╝",
				"╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝ ╚═════╝ ",
			}

			dashboard.section.buttons.val = {
				dashboard.button("e", "  Explore", "<cmd>NvimTreeToggle<CR>"),
				dashboard.button("f", "  Find File", "<cmd>Telescope find_files<CR>"),
				dashboard.button("r", "  Recent Files", "<cmd>Telescope oldfiles<CR>"),
				dashboard.button("q", "  Quit", "<cmd>qa<CR>"),
			}

			alpha.setup(dashboard.opts)
		end,
	},

	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("trouble").setup({})
			vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Diagnostics" })
			vim.keymap.set("n", "<leader>xq", "<cmd>Trouble qflist toggle<CR>", { desc = "Quickfix" })
		end,
	},

	{
		"folke/twilight.nvim",
		cmd = { "Twilight", "TwilightEnable", "TwilightDisable" },
		config = function()
			require("twilight").setup()
			vim.keymap.set("n", "<leader>t", "<cmd>Twilight<CR>", { desc = "Toggle focus mode" })
		end,
	},
}
