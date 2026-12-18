-- ── Keymaps ──────────────────────────────────────────────────────────────────
-- Plugin keys live in their specs (lua/plugins/*) so they lazy-load on press.

local map = vim.keymap.set

-- Select all (overrides increment; <C-x> still decrements)
map("n", "<C-a>", "ggVG", { desc = "Select all" })
map("i", "<C-a>", "<Esc>ggVG", { desc = "Select all" })

-- System clipboard paste. Visual uses P so the replaced text never clobbers
-- the register: repeated pastes keep pasting the same thing.
-- Blockwise visual mode is still on <C-q>.
map("n", "<C-v>", '"+p', { desc = "Paste from system clipboard" })
map("v", "<C-v>", '"+P', { desc = "Paste from system clipboard" })
map({ "i", "c" }, "<C-v>", "<C-r>+", { desc = "Paste from system clipboard" })

-- Save from any mode
map({ "n", "i", "x", "s" }, "<C-s>", "<Cmd>write<CR><Esc>", { desc = "Save file" })

-- Clear search highlight
map("n", "<Esc>", "<Cmd>nohlsearch<CR><Esc>", { desc = "Clear search highlight" })

-- Move over wrapped lines naturally (counts still use real lines)
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Down" })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Up" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Keep selection after indenting
map("x", "<", "<gv", { desc = "Indent left" })
map("x", ">", ">gv", { desc = "Indent right" })

-- Finer undo steps while typing
for _, ch in ipairs({ ",", ".", ";" }) do
	map("i", ch, ch .. "<C-g>u")
end

-- Buffers
map("n", "<leader>bd", function()
	Snacks.bufdelete()
end, { desc = "Delete buffer (keep window)" })
map("n", "<leader>bo", function()
	Snacks.bufdelete.other()
end, { desc = "Delete other buffers" })
