-- ── Treesitter (nvim-treesitter `main` branch, required for Neovim 0.12) ──────
-- Highlighting and indent are started per buffer; folds come from the global
-- treesitter foldexpr in core/options. Missing parsers are built on demand,
-- which needs the `tree-sitter` CLI (>= 0.26.1) and a C compiler.

local ensure_installed = {
	"bash",
	"c",
	"diff",
	"json",
	"lua",
	"luadoc",
	"markdown",
	"markdown_inline",
	"nix",
	"query",
	"regex",
	"rust",
	"toml",
	"vim",
	"vimdoc",
	"yaml",
}

local function can_build()
	return vim.fn.executable("tree-sitter") == 1
		and (vim.fn.executable("cc") == 1 or vim.fn.executable("gcc") == 1 or vim.fn.executable("clang") == 1)
end

---@param buf integer
---@param lang string
local function attach(buf, lang)
	if not pcall(vim.treesitter.start, buf, lang) then
		return
	end
	if vim.treesitter.query.get(lang, "indents") then
		vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end
end

--- Once a parser has been built, re-run FileType for every loaded buffer of
--- `lang` (highlight, indent, fold cache) and recompute folds in its windows.
---@param lang string
local function reattach(lang)
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_loaded(buf) and vim.treesitter.language.get_lang(vim.bo[buf].filetype) == lang then
			vim.bo[buf].filetype = vim.bo[buf].filetype
			for _, win in ipairs(vim.fn.win_findbuf(buf)) do
				vim.wo[win][0].foldmethod = vim.wo[win][0].foldmethod
			end
		end
	end
end

return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false, -- main branch does not support lazy-loading
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")
			local buildable = can_build()

			if buildable then
				local installed = ts.get_installed("parsers")
				local missing = vim.tbl_filter(function(lang)
					return not vim.list_contains(installed, lang)
				end, ensure_installed)
				if #missing > 0 then
					ts.install(missing)
				end
			end

			local available ---@type table<string, true>?
			local tried = {} ---@type table<string, true>

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("VoidTreesitter", { clear = true }),
				callback = function(ev)
					local lang = vim.treesitter.language.get_lang(ev.match)
					if not lang then
						return
					end
					if vim.treesitter.language.add(lang) then
						return attach(ev.buf, lang)
					end

					-- No parser yet: build it once in the background, then re-attach.
					if not buildable or tried[lang] then
						return
					end
					if not available then
						available = {}
						for _, name in ipairs(ts.get_available()) do
							available[name] = true
						end
					end
					if not available[lang] then
						return
					end
					tried[lang] = true
					ts.install(lang):await(function(err, ok)
						if not err and ok then
							vim.schedule(function()
								reattach(lang)
							end)
						end
					end)
				end,
			})
		end,
	},
}
