-- ── UI: snacks, mini, noice, which-key, trouble, twilight ────────────────────

local header = table.concat({
	"██╗   ██╗ ██████╗ ██╗██████╗    ███╗   ███╗ ██████╗ ███╗   ██╗ ██████╗ ",
	"██║   ██║██╔═══██╗██║██╔══██╗   ████╗ ████║██╔═══██╗████╗  ██║██╔═══██╗",
	"██║   ██║██║   ██║██║██║  ██║   ██╔████╔██║██║   ██║██╔██╗ ██║██║   ██║",
	"╚██╗ ██╔╝██║   ██║██║██║  ██║   ██║╚██╔╝██║██║   ██║██║╚██╗██║██║   ██║",
	" ╚████╔╝ ╚██████╔╝██║██████╔╝   ██║ ╚═╝ ██║╚██████╔╝██║ ╚████║╚██████╔╝",
	"  ╚═══╝   ╚═════╝ ╚═╝╚═════╝    ╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═══╝ ╚═════╝ ",
}, "\n")

-- <leader>u* toggles (registered after startup)
local function setup_toggles()
	local toggle = Snacks.toggle
	toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
	toggle.option("spell", { name = "Spelling" }):map("<leader>us")
	toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>ur")
	toggle.line_number():map("<leader>ul")
	toggle.diagnostics():map("<leader>ud")
	toggle.inlay_hints():map("<leader>uh")
	toggle.indent():map("<leader>ui")
	toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
	toggle
		.new({
			id = "void_mono_strict",
			name = "Strict Monochrome",
			get = function()
				return vim.g.void_mono_strict == true
			end,
			set = function(state)
				vim.g.void_mono_strict = state
				vim.cmd.colorscheme("void-mono")
			end,
		})
		:map("<leader>um")
	toggle
		.new({
			id = "autoformat",
			name = "Format on Save",
			get = function()
				return not vim.g.disable_autoformat
			end,
			set = function(state)
				vim.g.disable_autoformat = not state
			end,
		})
		:map("<leader>uf")
end

return {
	--------------------------------------------------------------------------
	-- Snacks: dashboard, notifier, input, select, indent, words, scroll,
	-- bigfile, quickfile, lazygit, buffer delete, toggles
	--------------------------------------------------------------------------
	{
		"folke/snacks.nvim",
		lazy = false,
		priority = 1000,
		---@type snacks.Config
		opts = {
			bigfile = { size = 1.5 * 1024 * 1024 },
			quickfile = {},
			dashboard = {
				preset = {
					header = header,
					keys = {
						{ icon = "󰙅 ", key = "e", desc = "Explore", action = ":NvimTreeToggle" },
						{ icon = "󰱼 ", key = "f", desc = "Find File", action = ":Telescope find_files" },
						{ icon = "󰋚 ", key = "r", desc = "Recent Files", action = ":Telescope oldfiles" },
						{ icon = "󱎸 ", key = "g", desc = "Live Grep", action = ":Telescope live_grep" },
						{ icon = "󰝒 ", key = "n", desc = "New File", action = ":ene | startinsert" },
						{
							icon = "󰒓 ",
							key = "c",
							desc = "Config",
							action = ":Telescope find_files cwd=" .. vim.fn.stdpath("config"),
						},
						{ icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
						{ icon = "󰩈 ", key = "q", desc = "Quit", action = ":qa" },
					},
				},
			},
			notifier = { timeout = 2500 },
			input = {},
			picker = { ui_select = true }, -- vim.ui.select only; files/grep stay on telescope
			indent = {
				indent = { char = "▏" },
				scope = { enabled = false },
				animate = { enabled = false },
			},
			words = {},
			scroll = { enabled = not vim.g.neovide },
			lazygit = {},
		},
		keys = {
			{
				"<leader>gl",
				function()
					Snacks.lazygit()
				end,
				desc = "LazyGit",
			},
			{
				"<leader>n",
				function()
					Snacks.notifier.show_history()
				end,
				desc = "Notification history",
			},
		},
		config = function(_, opts)
			require("snacks").setup(opts)
			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				once = true,
				callback = setup_toggles,
			})
		end,
	},

	--------------------------------------------------------------------------
	-- mini.nvim: statusline + icons now, editing modules after startup
	--------------------------------------------------------------------------
	{
		"nvim-mini/mini.nvim",
		version = false,
		lazy = false,
		config = function()
			-- Icons: monochrome via theme groups; also serves nvim-web-devicons users
			require("mini.icons").setup()
			MiniIcons.mock_nvim_web_devicons()

			local statusline = require("mini.statusline")
			statusline.setup({
				use_icons = false,
				content = {
					active = function()
						local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
						local git = statusline.section_git({ trunc_width = 40 })
						local diff = statusline.section_diff({ trunc_width = 75 })
						local diagnostics = statusline.section_diagnostics({ trunc_width = 75 })
						local lsp = statusline.section_lsp({ trunc_width = 75 })
						local filename = statusline.section_filename({ trunc_width = 140 })
						local fileinfo = statusline.section_fileinfo({ trunc_width = 120 })
						local location = statusline.section_location({ trunc_width = 75 })
						local search = statusline.section_searchcount({ trunc_width = 75 })
						local reg = vim.fn.reg_recording()

						return statusline.combine_groups({
							{ hl = mode_hl, strings = { mode } },
							{ hl = "VoidRecording", strings = { reg ~= "" and ("REC @" .. reg) or "" } },
							{ hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics, lsp } },
							"%<",
							{ hl = "MiniStatuslineFilename", strings = { filename } },
							"%=",
							{ hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
							{ hl = mode_hl, strings = { search, location } },
						})
					end,
				},
			})

			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				once = true,
				callback = function()
					-- a/i textobjects: q quotes, b brackets, f calls, a args, t tags, ...
					-- "next" variants disabled to keep Neovim 0.12's an/in node selection
					require("mini.ai").setup({
						n_lines = 500,
						mappings = { around_next = "", inside_next = "" },
					})
					-- <A-h/j/k/l> move lines and selections
					require("mini.move").setup()
					-- gS split/join arguments
					require("mini.splitjoin").setup()
				end,
			})
		end,
	},

	--------------------------------------------------------------------------
	-- Command line, messages, LSP progress
	--------------------------------------------------------------------------
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = { "MunifTanjim/nui.nvim" },
		opts = {
			lsp = {
				progress = { enabled = true },
				signature = { enabled = false }, -- blink.cmp owns signature help
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
				},
			},
			presets = {
				bottom_search = true,
				command_palette = true,
				long_message_to_split = true,
				lsp_doc_border = true,
			},
		},
	},

	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			win = { border = "single" },
			spec = {
				{ "<leader>b", group = "buffer" },
				{ "<leader>c", group = "code" },
				{ "<leader>d", group = "debug" },
				{ "<leader>f", group = "files" },
				{ "<leader>g", group = "git" },
				{ "<leader>l", group = "lsp" },
				{ "<leader>r", group = "run" },
				{ "<leader>s", group = "search" },
				{ "<leader>u", group = "ui" },
				{ "<leader>x", group = "diagnostics" },
			},
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer keymaps",
			},
		},
	},

	--------------------------------------------------------------------------
	-- Trouble + Twilight
	--------------------------------------------------------------------------
	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		opts = {},
		keys = {
			{ "<leader>xx", "<Cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics" },
			{ "<leader>xX", "<Cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer diagnostics" },
			{ "<leader>xq", "<Cmd>Trouble qflist toggle<CR>", desc = "Quickfix" },
			{ "<leader>xs", "<Cmd>Trouble symbols toggle<CR>", desc = "Symbols" },
		},
	},

	{
		"folke/twilight.nvim",
		cmd = { "Twilight", "TwilightEnable", "TwilightDisable" },
		opts = {},
		keys = {
			{ "<leader>t", "<Cmd>Twilight<CR>", desc = "Toggle focus mode" },
		},
	},
}
