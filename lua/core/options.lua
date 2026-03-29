vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.signcolumn = "yes"
vim.opt.guicursor = "n-v-c:block,i:block"
vim.opt.cursorline = true
vim.opt.showmode = false
vim.opt.laststatus = 3
vim.opt.cmdheight = 0
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.pumblend = 10
vim.opt.fillchars = { eob = " " }

vim.diagnostic.config({
  virtual_text = {
    prefix = "❯",
    spacing = 4,
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  float = {
    border = "single",
    source = "if_many",
  },
})
