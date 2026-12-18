local function noctalia_palette()
	local data_home = vim.env.XDG_DATA_HOME or (vim.env.HOME .. "/.local/share")
	local ok, p = pcall(dofile, data_home .. "/noctalia/nvim.lua")
	local defaults = {
		bg = "#1a1a1a",
		bg_alt = "#202020",
		bg_hi = "#2a2a2a",
		fg = "#e0e0e0",
		fg_dim = "#a0a0a0",
		muted = "#707070",
		border = "#404040",
		accent = "#8ab4f8",
		on_accent = "#101010",
		secondary = "#c59ef0",
		tertiary = "#f0c674",
		error = "#ef6b73",
		selection = "#3a3a3a",
	}
	if ok and type(p) == "table" then
		return vim.tbl_extend("force", defaults, p)
	end
	return defaults
end

local function hex_to_rgb(c)
	c = c:gsub("#", "")
	return tonumber(c:sub(1, 2), 16), tonumber(c:sub(3, 4), 16), tonumber(c:sub(5, 6), 16)
end

-- Mix colour `a` over `b`; t is the weight of `a` (0..1).
local function blend(a, b, t)
	local ok, ar, ag, ab = pcall(hex_to_rgb, a)
	local ok2, br, bg, bb = pcall(hex_to_rgb, b)
	if not (ok and ok2 and ar and br) then
		return b
	end
	local function mix(x, y)
		return math.floor(x * t + y * (1 - t) + 0.5)
	end
	return string.format("#%02x%02x%02x", mix(ar, br), mix(ag, bg), mix(ab, bb))
end

local function apply_noctalia()
	local p = noctalia_palette()
	local hl = vim.api.nvim_set_hl

	vim.cmd("highlight clear")
	vim.g.colors_name = "noctalia"
	vim.o.background = "dark"

	hl(0, "Normal", { fg = p.fg, bg = p.bg })
	hl(0, "NormalFloat", { fg = p.fg, bg = p.bg_alt })
	hl(0, "FloatBorder", { fg = p.border, bg = p.bg_alt })
	hl(0, "CursorLine", { bg = p.bg_alt })
	hl(0, "CursorLineNr", { fg = p.accent, bold = true })
	hl(0, "LineNr", { fg = p.muted })
	hl(0, "SignColumn", { bg = p.bg })
	hl(0, "Visual", { bg = p.selection })
	hl(0, "Search", { fg = p.on_accent, bg = p.tertiary })
	hl(0, "IncSearch", { fg = p.on_accent, bg = p.accent })
	hl(0, "MatchParen", { fg = p.accent, bold = true, underline = true })
	hl(0, "Pmenu", { fg = p.fg, bg = p.bg_hi })
	hl(0, "PmenuSel", { fg = p.on_accent, bg = p.accent })
	hl(0, "StatusLine", { fg = p.fg, bg = p.bg_alt })
	hl(0, "Folded", { fg = p.fg_dim, bg = p.bg_alt })
	hl(0, "NonText", { fg = p.border })
	hl(0, "Whitespace", { fg = p.border })
	hl(0, "Directory", { fg = p.accent })
	hl(0, "Title", { fg = p.accent, bold = true })
	hl(0, "Todo", { fg = p.bg, bg = p.tertiary, bold = true })
	hl(0, "WinSeparator", { fg = p.border })
	hl(0, "StatusLineNC", { fg = p.muted, bg = p.bg_alt })
	hl(0, "TabLine", { fg = p.fg_dim, bg = p.bg_alt })
	hl(0, "TabLineSel", { fg = p.accent, bg = p.bg, bold = true })
	hl(0, "TabLineFill", { bg = p.bg_alt })
	hl(0, "ColorColumn", { bg = p.bg_alt })
	hl(0, "FoldColumn", { fg = p.muted })
	hl(0, "Conceal", { fg = p.muted })
	hl(0, "Question", { fg = p.accent })
	hl(0, "MoreMsg", { fg = p.accent })
	hl(0, "ModeMsg", { fg = p.fg_dim })
	hl(0, "Underlined", { fg = p.accent, underline = true })
	hl(0, "SpecialKey", { fg = p.border })
	hl(0, "QuickFixLine", { bg = p.selection })
	hl(0, "FloatTitle", { fg = p.accent, bg = p.bg_alt, bold = true })
	hl(0, "PmenuSbar", { bg = p.bg_hi })
	hl(0, "PmenuThumb", { bg = p.muted })
	hl(0, "WinBar", { fg = p.fg_dim, bg = p.bg })
	hl(0, "WinBarNC", { fg = p.muted, bg = p.bg })

	-- Diffs: accent = added, tertiary = changed, error = removed.
	hl(0, "DiffAdd", { bg = blend(p.accent, p.bg, 0.2) })
	hl(0, "DiffChange", { bg = blend(p.tertiary, p.bg, 0.15) })
	hl(0, "DiffDelete", { fg = blend(p.error, p.bg, 0.6), bg = blend(p.error, p.bg, 0.15) })
	hl(0, "DiffText", { bg = blend(p.tertiary, p.bg, 0.35) })
	hl(0, "Added", { fg = p.accent })
	hl(0, "Changed", { fg = p.tertiary })
	hl(0, "Removed", { fg = p.error })

	hl(0, "LspReferenceText", { bg = p.selection })
	hl(0, "LspReferenceRead", { bg = p.selection })
	hl(0, "LspReferenceWrite", { bg = p.selection, underline = true })
	hl(0, "LspInlayHint", { fg = p.muted, italic = true })
	hl(0, "SpellBad", { undercurl = true, sp = p.error })
	hl(0, "SpellCap", { undercurl = true, sp = p.tertiary })

	hl(0, "Comment", { fg = p.muted, italic = true })
	hl(0, "Constant", { fg = p.secondary })
	hl(0, "String", { fg = p.tertiary })
	hl(0, "Number", { fg = p.secondary })
	hl(0, "Identifier", { fg = p.fg })
	hl(0, "Function", { fg = p.accent })
	hl(0, "Statement", { fg = p.accent })
	hl(0, "Keyword", { fg = p.accent })
	hl(0, "Operator", { fg = p.fg_dim })
	hl(0, "PreProc", { fg = p.secondary })
	hl(0, "Type", { fg = p.secondary })
	hl(0, "Special", { fg = p.tertiary })
	hl(0, "Error", { fg = p.error })
	hl(0, "ErrorMsg", { fg = p.error, bold = true })
	hl(0, "WarningMsg", { fg = p.tertiary })

	hl(0, "DiagnosticError", { fg = p.error })
	hl(0, "DiagnosticWarn", { fg = p.tertiary })
	hl(0, "DiagnosticInfo", { fg = p.accent })
	hl(0, "DiagnosticHint", { fg = p.secondary })
	hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = p.error })
	hl(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = p.tertiary })
	hl(0, "DiagnosticUnderlineInfo", { undercurl = true, sp = p.accent })
	hl(0, "DiagnosticUnderlineHint", { undercurl = true, sp = p.secondary })

	local ansi = {
		p.bg_hi,
		p.error,
		p.secondary,
		p.tertiary,
		p.accent,
		p.secondary,
		p.accent,
		p.fg_dim,
		p.muted,
		p.error,
		p.secondary,
		p.tertiary,
		p.accent,
		p.secondary,
		p.accent,
		p.fg,
	}
	for i, c in ipairs(ansi) do
		vim.g["terminal_color_" .. (i - 1)] = c
	end

	-- `highlight clear` wipes plugin highlights; this makes them re-apply
	-- (lualine, snacks, noice, gitsigns, ... all listen for ColorScheme).
	vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "noctalia", modeline = false })
end

apply_noctalia()
vim.api.nvim_create_autocmd("FocusGained", { callback = apply_noctalia })
-- Noctalia's post_hook sends SIGUSR1 after regenerating the palette (see home/noctalia.nix).
vim.api.nvim_create_autocmd("Signal", { pattern = "SIGUSR1", callback = apply_noctalia })
vim.api.nvim_create_user_command("NoctaliaReload", apply_noctalia, {})
