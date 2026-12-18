-- ── Neovide GUI ──────────────────────────────────────────────────────────────

if not vim.g.neovide then
	return
end

local map = vim.keymap.set

-- Ctrl+Shift+C / Ctrl+Shift+V (visual paste keeps the register intact)
map("n", "<C-S-v>", '"+p', { silent = true, desc = "Paste from system clipboard" })
map("v", "<C-S-v>", '"+P', { silent = true, desc = "Paste from system clipboard" })
map({ "i", "c" }, "<C-S-v>", "<C-r>+", { silent = true, desc = "Paste from system clipboard" })
map("v", "<C-S-c>", '"+y', { silent = true, desc = "Copy to system clipboard" })

-- Transparency
vim.g.neovide_opacity = 0.95
vim.g.neovide_normal_opacity = 0.95

-- Padding
vim.g.neovide_padding_top = 10
vim.g.neovide_padding_bottom = 10
vim.g.neovide_padding_left = 10
vim.g.neovide_padding_right = 10

-- Animations (snacks.scroll is disabled under Neovide to avoid double smoothing)
vim.g.neovide_cursor_animation_length = 0.05
vim.g.neovide_scroll_animation_length = 0.2
