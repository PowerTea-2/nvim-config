# Neovim · VOID MONO

Neovim 0.12 config: monochrome theme, lazy-loaded plugins, LSP + completion + formatting + debugging.

## Requirements

- Neovim **0.12+**, git
- Nerd Font **v3** (icons)
- `rg` (telescope), `make` (telescope-fzf-native, optional)
- `tree-sitter` CLI **0.26.1+** and a C compiler: nvim-treesitter (`main` branch) builds parsers with them.
  Without them only Neovim's bundled parsers are used (c, lua, markdown, query, vim, vimdoc).
- Optional: `lazygit`, a clipboard tool (`wl-clipboard` / `xclip`), formatters `stylua` `rustfmt` `prettier`

NixOS: `environment.systemPackages = with pkgs; [ tree-sitter gcc gnumake ripgrep lazygit wl-clipboard ];`

## Install / upgrade

```bash
cp -a ~/.config/nvim ~/.config/nvim.bak-$(date +%F)
git clone https://github.com/PowerTea-2/nvim-config ~/.config/nvim
nvim
```

lazy.nvim bootstraps itself, installs plugins and builds parsers on first start; Mason installs `lua_ls` and
`rust_analyzer`. Coming from the previous single-file config, run `:Lazy sync` once: it moves nvim-treesitter to
`main` and removes dracula, nvim-notify, dressing, fidget, indent-blankline and nvim-web-devicons.

## Layout

```
init.lua                 entry: leader, core modules, colorscheme, lazy
colors/void-mono.lua     the colorscheme
lua/core/                options, keymaps, autocmds, commands, lsp, neovide, lazy bootstrap
lua/plugins/             one spec file per area: ui, navigation, editor, git, lsp,
                         completion, formatting, treesitter, dap, runner
```

## Theme

`void-mono`: grayscale where brightness carries meaning: definitions brightest, calls and types bright, keywords
mid and bold, strings mid, comments dim italic. Diagnostics, git and diffs keep muted tints so errors still stand out.

- `<leader>ub` dark / light (or `:set bg=light`)
- `<leader>um` strict mode: pure grayscale, tints included. Default it with `vim.g.void_mono_strict = true`
  before `vim.cmd.colorscheme("void-mono")` in `init.lua`.

## Keys

Leader is `Space`. `<leader>?` lists the current buffer's keys; `Space` alone opens which-key.

**Kept from the previous config**

| Key | Action |
| --- | --- |
| `<C-a>` | select all |
| `<C-v>` | paste system clipboard (n, v, i, c). Blockwise visual is `<C-q>` |
| `K` `gd` `gr` `gi` | hover, definition, references, implementation |
| `<leader>rn` `<leader>ca` | rename, code action |
| `<leader>ld` `<leader>lf` | line diagnostics, format (now any buffer, also visual range) |
| `<leader>e` | file tree |
| `<leader>ff` `fg` `fb` `fa` `fn` | files, grep, buffers, files in `~`, files in `/etc/nixos` |
| `<leader>S` `<leader>sw` | Spectre, search word (or visual selection) |
| `<leader>j` | flash jump |
| `<leader>xx` `<leader>xq` | Trouble diagnostics, quickfix |
| `<leader>t` | Twilight |
| `<leader>db` `dc` `di` `do` `dO` | breakpoint, continue, step into / over / out |
| `<leader>rr` `<leader>rt` | run task, task list |
| `<leader>gl` | LazyGit |
| `\` | vim-visual-multi leader (`<C-n>` add cursor) |
| `<C-S-v>` `<C-S-c>` | Neovide paste / copy |

**Added**

| Key | Action |
| --- | --- |
| `<C-s>` | save (any mode) |
| `<Esc>` | clear search highlight |
| `<C-h/j/k/l>` | move between windows |
| `<A-h/j/k/l>` | move line / selection |
| `<` `>` (visual) | indent, keep selection |
| `gD` `gy` | declaration, type definition |
| `]d` `[d` | next / previous diagnostic, float shown |
| `]h` `[h`, `ih` | next / previous git hunk, hunk text object |
| `<leader>gs` `gr` `gS` `gR` | stage / reset hunk, stage / reset buffer |
| `<leader>gp` `gb` `gB` `gd` | preview hunk, blame line, blame buffer, diff |
| `<leader>fr` `fw` `f/` `fc` | recent files, grep word, search buffer, config files |
| `<leader>fs` `fd` `fh` `fk` `fR` | symbols, diagnostics, help, keymaps, resume |
| `<leader>sf` | search word in current file (Spectre) |
| `<leader>xX` `<leader>xs` | buffer diagnostics, symbols (Trouble) |
| `<leader>dB` `dl` `dt` `du` `de` | conditional breakpoint, run last, terminate, DAP UI, eval |
| `<leader>bd` `<leader>bo` | delete buffer (keep layout), delete other buffers |
| `<leader>n` | notification history |
| `<leader>u` + `w s r l d h i b m f` | toggle wrap, spell, relative numbers, numbers, diagnostics, inlay hints, indent guides, background, strict mono, format on save |
| `a` / `i` + `q b f a t` | text objects: quotes, brackets, call, argument, tag (mini.ai) |
| `gS` | split / join arguments |
| `zc` `zo` `za` | treesitter folds (all open on load) |

`gr` fires instantly in LSP buffers, so Neovim's `grn`/`gra`/`grr`/`gri` defaults are shadowed there; use the
leader maps above.

## Behaviour

- Format on save (conform, LSP fallback). Toggle with `<leader>uf`, per buffer with `:let b:disable_autoformat = 1`.
- Inlay hints on where the server supports them; references under the cursor are highlighted.
- Parsers missing for a filetype are built in the background on first open.
- Files over 1.5 MB open in big-file mode (no treesitter, LSP or folds).
- Reopens files at the last cursor position, flashes yanks, creates missing directories on save,
  reloads files changed outside Neovim, `q` closes help / quickfix / checkhealth windows.
- `:MkFile` creates the current file's parent directories and writes it.
- Macro recording shows `REC @q` in the statusline.
