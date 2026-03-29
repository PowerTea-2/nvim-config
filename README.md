# Neovim modular pack

## Files
- `init.lua`
- `lua/core/options.lua`
- `lua/core/keymaps.lua`
- `lua/core/autocmds.lua`
- `lua/plugins/catppuccin.lua`
- `lua/plugins/lsp.lua`
- `lua/plugins/cmp.lua`
- `lua/plugins/navigation.lua`
- `lua/plugins/ui.lua`
- `lua/plugins/editor.lua`
- `lua/plugins/git.lua`
- `lua/plugins/treesitter.lua`
- `lua/plugins/formatting.lua`
- `lua/plugins/dap.lua`
- `lua/plugins/runner.lua`

## Install
1. Backup your current config:
   ```bash
   cp -a ~/.config/nvim ~/.config/nvim.backup-$(date +%F-%H%M)
   ```
2. Put these files into `~/.config/nvim/`
3. Open Neovim and run:
   ```vim
   :Lazy sync
   :Mason
   ```

## Useful keys
- `<C-a>` select all
- `<leader>e` explorer
- `<leader>ff` find files
- `<leader>fg` live grep
- `<leader>fb` buffers
- `<leader>S` spectre
- `<leader>sw` search current word
- `<leader>j` flash jump
- `<leader>xx` diagnostics
- `<leader>xq` quickfix
- `<leader>rr` run task
- `<leader>rt` task list
- `<leader>db` breakpoint
- `<leader>dc` debug continue
