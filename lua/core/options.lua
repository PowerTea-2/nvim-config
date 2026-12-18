-- ── Options ──────────────────────────────────────────────────────────────────

local opt = vim.opt

-- UI
opt.termguicolors = true
opt.background = "dark" -- locked: `:set bg=light` flips void-mono to its light variant
opt.number = true
opt.relativenumber = false
opt.signcolumn = "yes"
opt.cursorline = true
opt.guicursor = "n-v-c:block,i:block"
opt.showmode = false
opt.laststatus = 3
opt.cmdheight = 0
opt.pumheight = 12
opt.pumblend = 10
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.smoothscroll = true
opt.splitright = true
opt.splitbelow = true
opt.splitkeep = "screen"
opt.linebreak = true
opt.breakindent = true
opt.list = true
opt.listchars = { tab = "  ", trail = "·", nbsp = "␣", extends = "›", precedes = "‹" }
opt.fillchars = { eob = " ", fold = " ", foldopen = " ", foldclose = " ", diff = "╱" }
opt.shortmess:append({ W = true, I = true, c = true, C = true })
opt.synmaxcol = 300

-- Editing
opt.undofile = true
opt.undolevels = 10000
opt.swapfile = false
opt.confirm = true
opt.virtualedit = "block"
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.shiftround = true
opt.smartindent = true
opt.completeopt = { "menu", "menuone", "noselect" }
opt.spelllang = { "en" }
opt.spelloptions:append("camel")

-- Search & command line
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"
opt.wildmode = { "longest:full", "full" }

-- Timing
opt.updatetime = 250
opt.timeoutlen = 400

-- Folds: treesitter where a parser is attached, none elsewhere (all open on load)
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldtext = ""

-- Jumps & diffs
opt.jumpoptions:append("view")
opt.diffopt:append("algorithm:histogram")

-- Clipboard: deferred, provider detection costs startup time.
vim.schedule(function()
	opt.clipboard = "unnamedplus"
end)
