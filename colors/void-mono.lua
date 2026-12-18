-- ╭─────────────────────────────────────────────────────────────────────────╮
-- │  VOID MONO · monochrome colorscheme                                     │
-- │                                                                         │
-- │  :colorscheme void-mono          dark by default                        │
-- │  :set background=light           light variant (reloads automatically)  │
-- │  vim.g.void_mono_strict = true   pure grayscale, no semantic tints      │
-- │                                                                         │
-- │  Syntax is grayscale only: hierarchy comes from luminance + weight.     │
-- │  Muted tints are reserved for meaning (errors, warnings, git diffs).    │
-- ╰─────────────────────────────────────────────────────────────────────────╯

vim.cmd("highlight clear")
vim.g.colors_name = "void-mono"

local light = vim.o.background == "light"
local strict = vim.g.void_mono_strict == true

-- ── Palette ──────────────────────────────────────────────────────────────────
--  bg_dim  sidebars            ghost  indent guides
--  bg      canvas              faint  line numbers, non-text
--  bg_alt  cursorline, status  dim    comments
--  bg_float floats, menus      mute   punctuation, operators
--  bg_sel  references, chips   mid    keywords, strings
--  bg_vis  visual, selection   fg     text, variables
--  border  float borders       hi     functions, types, constants
--  line    window separators   max    emphasis, definitions

-- stylua: ignore
local c = light and {
	bg_dim = "#e6e6e6", bg = "#f2f2f2", bg_alt = "#e9e9e9", bg_float = "#ececec",
	bg_sel = "#e0e0e0", bg_vis = "#d3d3d3", border = "#bdbdbd", line = "#d6d6d6",
	ghost  = "#e0e0e0", faint = "#a8a8a8", dim = "#858585", mute = "#6e6e6e",
	mid    = "#555555", fg = "#2f2f2f", hi = "#1a1a1a", max = "#000000",
	red    = "#a34d4d", yellow = "#866827", green = "#4a7245", blue = "#49668c",
	diff_add = "#dfe9dd", diff_delete = "#f1dede", diff_change = "#e4e4e4", diff_text = "#d2d2d2",
} or {
	bg_dim = "#0c0c0c", bg = "#111111", bg_alt = "#1a1a1a", bg_float = "#171717",
	bg_sel = "#222222", bg_vis = "#2c2c2c", border = "#363636", line = "#262626",
	ghost  = "#202020", faint = "#525252", dim = "#6e6e6e", mute = "#878787",
	mid    = "#a2a2a2", fg = "#c9c9c9", hi = "#e3e3e3", max = "#fafafa",
	red    = "#cf8a8a", yellow = "#cdb787", green = "#92b08e", blue = "#8ea6c2",
	diff_add = "#152016", diff_delete = "#231616", diff_change = "#1b1b1b", diff_text = "#2b2b2b",
}

-- ── Semantic roles ───────────────────────────────────────────────────────────
-- stylua: ignore
local s = strict and {
	error = c.max, warn = c.hi, info = c.fg, hint = c.mid, ok = c.fg,
	add = c.fg, change = c.dim, delete = c.max,
	diff_add = c.bg_sel, diff_change = c.bg_alt, diff_delete = c.bg_dim, diff_text = c.bg_vis,
} or {
	error = c.red, warn = c.yellow, info = c.blue, hint = c.mid, ok = c.green,
	add = c.green, change = c.yellow, delete = c.red,
	diff_add = c.diff_add, diff_change = c.diff_change, diff_delete = c.diff_delete, diff_text = c.diff_text,
}

local chip = function(bg)
	return { fg = c.bg, bg = bg, bold = true }
end

-- ── Highlight groups ─────────────────────────────────────────────────────────
-- stylua: ignore
local groups = {
	-- Editor ─────────────────────────────────────────────────────────────────
	Normal               = { fg = c.fg, bg = c.bg },
	NormalNC             = { link = "Normal" },
	NormalFloat          = { fg = c.fg, bg = c.bg_float },
	FloatBorder          = { fg = c.border, bg = c.bg_float },
	FloatTitle           = { fg = c.max, bg = c.bg_float, bold = true },
	FloatFooter          = { fg = c.dim, bg = c.bg_float },
	FloatShadow          = { bg = "#000000", blend = 70 },
	FloatShadowThrough   = { bg = "#000000", blend = 100 },
	WinSeparator         = { fg = c.line },
	Cursor               = { fg = c.bg, bg = c.max },
	lCursor              = { link = "Cursor" },
	CursorIM             = { link = "Cursor" },
	TermCursor           = { reverse = true },
	CursorLine           = { bg = c.bg_alt },
	CursorColumn         = { bg = c.bg_alt },
	ColorColumn          = { bg = c.bg_alt },
	CursorLineNr         = { fg = c.max, bold = true },
	LineNr               = { fg = c.faint },
	SignColumn           = { fg = c.faint },
	FoldColumn           = { fg = c.faint },
	Folded               = { fg = c.dim, bg = c.bg_alt, italic = true },
	Visual               = { bg = c.bg_vis },
	Search               = { fg = c.bg, bg = c.mid },
	CurSearch            = { fg = c.bg, bg = c.max, bold = true },
	IncSearch            = { link = "CurSearch" },
	Substitute           = { fg = c.bg, bg = c.hi, bold = true },
	MatchParen           = { fg = c.max, bg = c.bg_vis, bold = true },
	QuickFixLine         = { bg = c.bg_sel, bold = true },
	NonText              = { fg = c.faint },
	Whitespace           = { fg = c.faint },
	SpecialKey           = { fg = c.dim },
	EndOfBuffer          = { fg = c.bg },
	Conceal              = { fg = c.dim },
	Directory            = { fg = c.hi, bold = true },
	Title                = { fg = c.max, bold = true },
	SnippetTabstop       = { bg = c.bg_sel },
	SnippetTabstopActive = { bg = c.bg_vis },

	-- Popup menu ─────────────────────────────────────────────────────────────
	Pmenu                = { fg = c.fg, bg = c.bg_float },
	PmenuSel             = { fg = c.max, bg = c.bg_vis, bold = true },
	PmenuKind            = { fg = c.mid, bg = c.bg_float },
	PmenuKindSel         = { fg = c.max, bg = c.bg_vis },
	PmenuExtra           = { fg = c.dim, bg = c.bg_float },
	PmenuExtraSel        = { fg = c.mid, bg = c.bg_vis },
	PmenuMatch           = { fg = c.max, bold = true },
	PmenuMatchSel        = { fg = c.max, bold = true, underline = true },
	PmenuSbar            = { bg = c.bg_sel },
	PmenuThumb           = { bg = c.faint },
	PmenuBorder          = { fg = c.border, bg = c.bg_float },
	WildMenu             = { link = "PmenuSel" },

	-- Status / tab / win bars ────────────────────────────────────────────────
	StatusLine           = { fg = c.mid, bg = c.bg_alt },
	StatusLineNC         = { fg = c.dim, bg = c.bg_alt },
	TabLine              = { fg = c.dim, bg = c.bg_alt },
	TabLineFill          = { bg = c.bg_dim },
	TabLineSel           = { fg = c.max, bg = c.bg, bold = true },
	WinBar               = { fg = c.mid, bold = true },
	WinBarNC             = { fg = c.dim },

	-- Messages ───────────────────────────────────────────────────────────────
	MsgArea              = { fg = c.fg },
	MsgSeparator         = { fg = c.border, bg = c.bg_alt },
	ModeMsg              = { fg = c.hi, bold = true },
	MoreMsg              = { fg = c.hi, bold = true },
	Question             = { fg = c.hi, bold = true },
	ErrorMsg             = { fg = s.error, bold = true },
	WarningMsg           = { fg = s.warn },
	OkMsg                = { fg = s.ok },

	-- Spelling ───────────────────────────────────────────────────────────────
	SpellBad             = { sp = s.error, undercurl = true },
	SpellCap             = { sp = s.warn, undercurl = true },
	SpellRare            = { sp = s.info, undercurl = true },
	SpellLocal           = { sp = c.mid, undercurl = true },

	-- Diff ───────────────────────────────────────────────────────────────────
	DiffAdd              = { bg = s.diff_add },
	DiffChange           = { bg = s.diff_change },
	DiffDelete           = { fg = c.faint, bg = s.diff_delete },
	DiffText             = { bg = s.diff_text, bold = true },
	Added                = { fg = s.add },
	Changed              = { fg = s.change },
	Removed              = { fg = s.delete },

	-- Syntax (legacy groups) ─────────────────────────────────────────────────
	Comment              = { fg = c.dim, italic = true },
	SpecialComment       = { fg = c.mid, italic = true },
	Constant             = { fg = c.hi },
	String               = { fg = c.mid },
	Character            = { fg = c.hi },
	Number               = { fg = c.hi },
	Float                = { link = "Number" },
	Boolean              = { fg = c.hi, bold = true },
	Identifier           = { fg = c.fg },
	Function             = { fg = c.hi },
	Statement            = { fg = c.mid, bold = true },
	Operator             = { fg = c.mute },
	Exception            = { fg = c.fg, bold = true },
	PreProc              = { fg = c.mid },
	Type                 = { fg = c.hi },
	Special              = { fg = c.hi },
	SpecialChar          = { fg = c.hi, bold = true },
	Tag                  = { fg = c.hi },
	Delimiter            = { fg = c.mute },
	Debug                = { fg = c.mid },
	Underlined           = { underline = true },
	Ignore               = { fg = c.faint },
	Error                = { fg = s.error, bold = true },
	Todo                 = chip(c.hi),

	-- Treesitter ─────────────────────────────────────────────────────────────
	["@variable"]                   = { fg = c.fg },
	["@variable.builtin"]           = { fg = c.fg, italic = true },
	["@variable.parameter"]         = { fg = c.fg, italic = true },
	["@variable.parameter.builtin"] = { fg = c.fg, italic = true },
	["@variable.member"]            = { fg = c.fg },
	["@property"]                   = { fg = c.fg },
	["@constant"]                   = { link = "Constant" },
	["@constant.builtin"]           = { fg = c.hi, bold = true },
	["@constant.macro"]             = { link = "Constant" },
	["@module"]                     = { fg = c.fg },
	["@module.builtin"]             = { fg = c.fg, italic = true },
	["@label"]                      = { fg = c.mid },
	["@string"]                     = { link = "String" },
	["@string.documentation"]       = { fg = c.dim, italic = true },
	["@string.regexp"]              = { fg = c.mid, italic = true },
	["@string.escape"]              = { fg = c.hi, bold = true },
	["@string.special"]             = { fg = c.hi },
	["@string.special.symbol"]      = { fg = c.hi },
	["@string.special.url"]         = { fg = c.fg, underline = true },
	["@string.special.path"]        = { fg = c.fg, underline = true },
	["@character"]                  = { link = "Character" },
	["@character.special"]          = { link = "SpecialChar" },
	["@boolean"]                    = { link = "Boolean" },
	["@number"]                     = { link = "Number" },
	["@number.float"]               = { link = "Number" },
	["@type"]                       = { link = "Type" },
	["@type.builtin"]               = { fg = c.hi, italic = true },
	["@type.definition"]            = { fg = c.max, bold = true },
	["@attribute"]                  = { fg = c.mid, italic = true },
	["@attribute.builtin"]          = { fg = c.mid, italic = true },
	["@function"]                   = { fg = c.max, bold = true },
	["@function.call"]              = { fg = c.hi },
	["@function.builtin"]           = { fg = c.hi, italic = true },
	["@function.macro"]             = { fg = c.hi, italic = true },
	["@function.method"]            = { link = "@function" },
	["@function.method.call"]       = { link = "@function.call" },
	["@constructor"]                = { fg = c.hi },
	["@constructor.lua"]            = { fg = c.mute },
	["@operator"]                   = { link = "Operator" },
	["@keyword"]                    = { link = "Statement" },
	["@keyword.return"]             = { fg = c.fg, bold = true },
	["@keyword.exception"]          = { fg = c.fg, bold = true },
	["@keyword.directive"]          = { fg = c.mid },
	["@keyword.import"]             = { fg = c.mid },
	["@punctuation"]                = { link = "Delimiter" },
	["@punctuation.delimiter"]      = { link = "Delimiter" },
	["@punctuation.bracket"]        = { link = "Delimiter" },
	["@punctuation.special"]        = { fg = c.mid },
	["@comment"]                    = { link = "Comment" },
	["@comment.documentation"]      = { fg = c.dim, italic = true },
	["@comment.error"]              = chip(s.error),
	["@comment.warning"]            = chip(s.warn),
	["@comment.todo"]               = chip(c.hi),
	["@comment.note"]               = chip(c.mid),
	["@tag"]                        = { fg = c.hi },
	["@tag.builtin"]                = { fg = c.hi },
	["@tag.attribute"]              = { fg = c.mid, italic = true },
	["@tag.delimiter"]              = { fg = c.mute },
	["@diff.plus"]                  = { link = "Added" },
	["@diff.minus"]                 = { link = "Removed" },
	["@diff.delta"]                 = { link = "Changed" },
	["@markup"]                     = { fg = c.fg },
	["@markup.heading"]             = { fg = c.max, bold = true },
	["@markup.heading.1"]           = { fg = c.max, bold = true, underline = true },
	["@markup.heading.2"]           = { fg = c.max, bold = true },
	["@markup.heading.3"]           = { fg = c.hi, bold = true },
	["@markup.heading.4"]           = { fg = c.hi, bold = true },
	["@markup.heading.5"]           = { fg = c.fg, bold = true },
	["@markup.heading.6"]           = { fg = c.fg, bold = true },
	["@markup.heading.1.delimiter.vimdoc"] = { fg = c.bg, bg = c.bg, sp = c.faint, underdouble = true, nocombine = true },
	["@markup.heading.2.delimiter.vimdoc"] = { fg = c.bg, bg = c.bg, sp = c.faint, underline = true, nocombine = true },
	["@markup.strong"]              = { bold = true },
	["@markup.italic"]              = { italic = true },
	["@markup.strikethrough"]       = { strikethrough = true },
	["@markup.underline"]           = { underline = true },
	["@markup.quote"]               = { fg = c.dim, italic = true },
	["@markup.math"]                = { fg = c.hi },
	["@markup.link"]                = { fg = c.fg },
	["@markup.link.label"]          = { fg = c.hi, underline = true },
	["@markup.link.url"]            = { fg = c.mid, underline = true },
	["@markup.raw"]                 = { fg = c.mid },
	["@markup.raw.markdown_inline"] = { fg = c.hi, bg = c.bg_sel },
	["@markup.list"]                = { fg = c.mid },
	["@markup.list.checked"]        = { fg = s.ok },
	["@markup.list.unchecked"]      = { fg = c.mid },

	-- LSP semantic tokens ────────────────────────────────────────────────────
	-- Calls stay regular; only declarations get the bold "definition" weight.
	["@lsp.type.function"]                = { link = "@function.call" },
	["@lsp.type.method"]                  = { link = "@function.method.call" },
	["@lsp.typemod.function.declaration"] = { link = "@function" },
	["@lsp.typemod.method.declaration"]   = { link = "@function.method" },
	["@lsp.type.typeParameter"]           = { link = "@type" },
	["@lsp.type.lifetime"]                = { fg = c.mid, italic = true },
	["@lsp.type.selfKeyword"]             = { link = "@variable.builtin" },
	["@lsp.type.builtinType"]             = { link = "@type.builtin" },
	["@lsp.type.formatSpecifier"]         = { link = "@string.special" },
	["@lsp.type.unresolvedReference"]     = { sp = s.error, undercurl = true },

	-- Diagnostics ────────────────────────────────────────────────────────────
	DiagnosticError            = { fg = s.error },
	DiagnosticWarn             = { fg = s.warn },
	DiagnosticInfo             = { fg = s.info },
	DiagnosticHint             = { fg = s.hint },
	DiagnosticOk               = { fg = s.ok },
	DiagnosticVirtualTextError = { fg = s.error, italic = true },
	DiagnosticVirtualTextWarn  = { fg = s.warn, italic = true },
	DiagnosticVirtualTextInfo  = { fg = s.info, italic = true },
	DiagnosticVirtualTextHint  = { fg = s.hint, italic = true },
	DiagnosticVirtualTextOk    = { fg = s.ok, italic = true },
	DiagnosticUnderlineError   = { sp = s.error, undercurl = true },
	DiagnosticUnderlineWarn    = { sp = s.warn, undercurl = true },
	DiagnosticUnderlineInfo    = { sp = s.info, underdotted = true },
	DiagnosticUnderlineHint    = { sp = s.hint, underdotted = true },
	DiagnosticUnderlineOk      = { sp = s.ok, underline = true },
	DiagnosticDeprecated       = { sp = c.dim, strikethrough = true },
	DiagnosticUnnecessary      = { fg = c.dim },

	-- LSP ────────────────────────────────────────────────────────────────────
	LspReferenceText            = { bg = c.bg_sel },
	LspReferenceRead            = { bg = c.bg_sel },
	LspReferenceWrite           = { bg = c.bg_sel, underline = true, sp = c.mid },
	LspInlayHint                = { fg = c.dim, bg = c.bg_alt, italic = true },
	LspCodeLens                 = { fg = c.dim, italic = true },
	LspCodeLensSeparator        = { fg = c.faint },
	LspSignatureActiveParameter = { fg = c.max, bold = true, underline = true },

	-- Git signs ──────────────────────────────────────────────────────────────
	GitSignsAdd              = { fg = s.add },
	GitSignsChange           = { fg = s.change },
	GitSignsDelete           = { fg = s.delete },
	GitSignsCurrentLineBlame = { fg = c.faint, italic = true },

	-- mini.statusline / mini.icons ───────────────────────────────────────────
	MiniStatuslineModeNormal  = chip(c.fg),
	MiniStatuslineModeInsert  = chip(c.max),
	MiniStatuslineModeVisual  = chip(c.mid),
	MiniStatuslineModeReplace = chip(s.error),
	MiniStatuslineModeCommand = chip(c.hi),
	MiniStatuslineModeOther   = chip(c.dim),
	MiniStatuslineDevinfo     = { fg = c.fg, bg = c.bg_vis },
	MiniStatuslineFilename    = { fg = c.mid, bg = c.bg_alt },
	MiniStatuslineFileinfo    = { fg = c.fg, bg = c.bg_vis },
	MiniStatuslineInactive    = { fg = c.dim, bg = c.bg_alt },
	VoidRecording             = chip(s.error),
	MiniIconsAzure            = { fg = c.mid },
	MiniIconsBlue             = { fg = c.mid },
	MiniIconsCyan             = { fg = c.mid },
	MiniIconsGreen            = { fg = c.mid },
	MiniIconsGrey             = { fg = c.dim },
	MiniIconsOrange           = { fg = c.fg },
	MiniIconsPurple           = { fg = c.fg },
	MiniIconsRed              = { fg = c.fg },
	MiniIconsYellow           = { fg = c.fg },

	-- snacks.nvim ────────────────────────────────────────────────────────────
	SnacksDashboardHeader  = { fg = c.hi, bold = true },
	SnacksDashboardIcon    = { fg = c.mid },
	SnacksDashboardKey     = { fg = c.max, bold = true },
	SnacksDashboardDesc    = { fg = c.fg },
	SnacksDashboardFooter  = { fg = c.dim, italic = true },
	SnacksDashboardSpecial = { fg = c.mid },
	SnacksDashboardDir     = { fg = c.dim },
	SnacksDashboardFile    = { fg = c.fg },
	SnacksDashboardTitle   = { fg = c.max, bold = true },
	SnacksIndent           = { fg = c.ghost },
	SnacksIndentScope      = { fg = c.faint },
	SnacksIndentChunk      = { fg = c.faint },
	SnacksInputIcon        = { fg = c.max },
	SnacksInputBorder      = { fg = c.border, bg = c.bg_float },
	SnacksInputTitle       = { fg = c.max, bold = true },
	SnacksPickerMatch      = { fg = c.max, bold = true },
	SnacksPickerToggle     = { fg = c.mid, bg = c.bg_sel, italic = true },
	SnacksNotifierBorderInfo  = { fg = c.border },
	SnacksNotifierIconInfo    = { fg = c.hi },
	SnacksNotifierTitleInfo   = { fg = c.hi, bold = true },
	SnacksNotifierFooterInfo  = { fg = c.dim },

	-- noice.nvim ─────────────────────────────────────────────────────────────
	NoiceCmdlineIcon              = { fg = c.max },
	NoiceCmdlineIconSearch        = { fg = c.max },
	NoiceCmdlinePopupBorder       = { fg = c.border, bg = c.bg_float },
	NoiceCmdlinePopupBorderSearch = { fg = c.mid, bg = c.bg_float },
	NoiceCmdlinePopupTitle        = { fg = c.max, bold = true },
	NoiceConfirmBorder            = { fg = c.border, bg = c.bg_float },
	NoiceVirtualText              = { fg = c.dim, italic = true },
	NoiceLspProgressSpinner       = { fg = c.hi },
	NoiceLspProgressTitle         = { fg = c.dim },
	NoiceLspProgressClient        = { fg = c.mid, bold = true },

	-- blink.cmp ──────────────────────────────────────────────────────────────
	BlinkCmpMenuBorder          = { fg = c.border, bg = c.bg_float },
	BlinkCmpLabelMatch          = { fg = c.max, bold = true },
	BlinkCmpLabelDeprecated     = { fg = c.dim, strikethrough = true },
	BlinkCmpLabelDetail         = { fg = c.dim },
	BlinkCmpLabelDescription    = { fg = c.dim },
	BlinkCmpKind                = { fg = c.mid },
	BlinkCmpSource              = { fg = c.dim, italic = true },
	BlinkCmpGhostText           = { fg = c.faint, italic = true },
	BlinkCmpDocBorder           = { fg = c.border, bg = c.bg_float },
	BlinkCmpDocSeparator        = { fg = c.border, bg = c.bg_float },
	BlinkCmpSignatureHelpBorder = { fg = c.border, bg = c.bg_float },

	-- telescope.nvim ─────────────────────────────────────────────────────────
	TelescopeNormal         = { fg = c.fg, bg = c.bg_float },
	TelescopeBorder         = { fg = c.border, bg = c.bg_float },
	TelescopeTitle          = chip(c.mid),
	TelescopePromptTitle    = chip(c.max),
	TelescopePreviewTitle   = chip(c.dim),
	TelescopePromptPrefix   = { fg = c.max, bold = true },
	TelescopePromptCounter  = { fg = c.dim },
	TelescopeSelection      = { fg = c.max, bg = c.bg_vis, bold = true },
	TelescopeSelectionCaret = { fg = c.max, bg = c.bg_vis, bold = true },
	TelescopeMultiSelection = { fg = c.hi, bg = c.bg_sel },
	TelescopeMultiIcon      = { fg = c.max },
	TelescopeMatching       = { fg = c.max, bold = true, underline = true },
	TelescopePreviewLine    = { bg = c.bg_vis },
	TelescopePreviewMatch   = { fg = c.max, bg = c.bg_vis, bold = true },

	-- nvim-tree ──────────────────────────────────────────────────────────────
	NvimTreeNormal            = { fg = c.fg, bg = c.bg_dim },
	NvimTreeWinSeparator      = { fg = c.line, bg = c.bg },
	NvimTreeEndOfBuffer       = { fg = c.bg_dim },
	NvimTreeCursorLine        = { bg = c.bg_sel },
	NvimTreeRootFolder        = { fg = c.max, bold = true },
	NvimTreeFolderName        = { fg = c.fg },
	NvimTreeOpenedFolderName  = { fg = c.hi, bold = true },
	NvimTreeEmptyFolderName   = { fg = c.dim },
	NvimTreeSymlinkFolderName = { fg = c.fg, italic = true },
	NvimTreeFolderIcon        = { fg = c.mid },
	NvimTreeIndentMarker      = { fg = c.faint },
	NvimTreeOpenedHL          = { fg = c.max, bold = true },
	NvimTreeSpecialFile       = { fg = c.hi, underline = true },
	NvimTreeExecFile          = { fg = c.hi, bold = true },
	NvimTreeImageFile         = { fg = c.fg },
	NvimTreeSymlink           = { fg = c.mid, italic = true },
	NvimTreeModifiedIcon      = { fg = s.change },
	NvimTreeBookmarkIcon      = { fg = c.max },
	NvimTreeWindowPicker      = chip(c.hi),
	NvimTreeLiveFilterPrefix  = { fg = c.max, bold = true },
	NvimTreeLiveFilterValue   = { fg = c.hi },
	NvimTreeCutHL             = { fg = c.dim, strikethrough = true },
	NvimTreeCopiedHL          = { underline = true },
	NvimTreeGitNewIcon        = { fg = s.add },
	NvimTreeGitStagedIcon     = { fg = s.add },
	NvimTreeGitDirtyIcon      = { fg = s.change },
	NvimTreeGitRenamedIcon    = { fg = s.change },
	NvimTreeGitMergeIcon      = { fg = s.delete },
	NvimTreeGitDeletedIcon    = { fg = s.delete },
	NvimTreeGitIgnoredIcon    = { fg = c.dim },

	-- trouble / which-key / flash / visual-multi ─────────────────────────────
	TroubleNormal   = { fg = c.fg, bg = c.bg_dim },
	TroubleNormalNC = { fg = c.fg, bg = c.bg_dim },
	WhichKeyBorder  = { fg = c.border, bg = c.bg_float },
	FlashBackdrop   = { fg = c.faint },
	FlashMatch      = { fg = c.hi, bg = c.bg_vis },
	FlashCurrent    = chip(c.mid),
	FlashLabel      = chip(c.max),
	VM_Mono         = chip(c.max),
	VM_Cursor       = chip(c.hi),
	VM_Extend       = { bg = c.bg_vis },
	VM_Insert       = { fg = c.bg, bg = c.fg },

	-- spectre ────────────────────────────────────────────────────────────────
	SpectreHeader  = { fg = c.mid, bold = true },
	SpectreBody    = { fg = c.fg },
	SpectreFile    = { fg = c.hi, bold = true },
	SpectreDir     = { fg = c.dim },
	SpectreBorder  = { fg = c.border },
	SpectreSearch  = { fg = c.mid, bg = s.diff_delete, strikethrough = true },
	SpectreReplace = { fg = c.max, bg = s.diff_add, bold = true },

	-- mason ──────────────────────────────────────────────────────────────────
	MasonHeader                      = chip(c.max),
	MasonHeaderSecondary             = chip(c.mid),
	MasonHighlight                   = { fg = c.max },
	MasonHighlightBlock              = chip(c.hi),
	MasonHighlightBlockBold          = chip(c.hi),
	MasonHighlightSecondary          = { fg = c.mid },
	MasonHighlightBlockSecondary     = chip(c.mid),
	MasonHighlightBlockBoldSecondary = chip(c.mid),
	MasonMuted                       = { fg = c.dim },
	MasonMutedBlock                  = { fg = c.bg, bg = c.dim },
	MasonMutedBlockBold              = chip(c.dim),

	-- nvim-dap ───────────────────────────────────────────────────────────────
	DapBreakpoint          = { fg = s.error },
	DapBreakpointCondition = { fg = s.warn },
	DapBreakpointRejected  = { fg = c.dim },
	DapLogPoint            = { fg = s.info },
	DapStopped             = { fg = c.max, bold = true },
	DapStoppedLine         = { bg = c.bg_sel },
	DapUIFloatBorder       = { link = "FloatBorder" },
}

for name, spec in pairs(groups) do
	vim.api.nvim_set_hl(0, name, spec)
end

-- ── Terminal palette ─────────────────────────────────────────────────────────
-- ANSI black stays dark and white stays light in both variants.
local tint = function(color, fallback)
	return strict and fallback or color
end
local black, white = c.bg_vis, c.fg
local bright_black, bright_white = c.faint, c.max
if light then
	black, white, bright_black, bright_white = c.fg, c.bg_vis, c.dim, c.bg
end
-- stylua: ignore
local term = {
	black, tint(c.red, c.hi), tint(c.green, c.fg), tint(c.yellow, c.hi),
	tint(c.blue, c.mid), c.mid, c.mute, white,
	bright_black, tint(c.red, c.max), tint(c.green, c.hi), tint(c.yellow, c.max),
	tint(c.blue, c.fg), c.hi, c.mid, bright_white,
}
for i, color in ipairs(term) do
	vim.g["terminal_color_" .. (i - 1)] = color
end
