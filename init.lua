-- ╭─────────────────────────────────────────────────────────────────────────╮
-- │              NEOVIM 0.12  ·  VOID MONO EDITION                          │
-- │     grayscale canvas · luminance hierarchy · muted semantic tints       │
-- ╰─────────────────────────────────────────────────────────────────────────╯
--
--  init.lua               entry point (this file)
--  colors/void-mono.lua   monochrome colorscheme (dark + light, strict mode)
--  lua/core/*             options, keymaps, autocmds, commands, lsp, neovide
--  lua/plugins/*          lazy.nvim specs, one file per area

-- Byte-compile and cache Lua modules
vim.loader.enable()

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- nvim-tree replaces netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("core.options")
require("core.keymaps")
require("core.autocmds")
require("core.commands")
require("core.lsp")
require("core.neovide")

vim.cmd.colorscheme("void-mono")

require("core.lazy")
