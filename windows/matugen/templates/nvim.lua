vim.cmd("highlight clear")
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "matugen"

local c = {
  bg = '{{colors.surface.default.hex}}',
  fg = '{{colors.on_surface.default.hex}}',
  dim = '{{colors.on_surface_variant.default.hex}}',
  primary = '{{colors.primary.default.hex}}',
  secondary = '{{colors.secondary.default.hex}}',
  tertiary = '{{colors.tertiary.default.hex}}',
  err = '{{colors.error.default.hex}}',
  box = '{{colors.surface_container.default.hex}}',
  box_hi = '{{colors.surface_container_high.default.hex}}',
  outline = '{{colors.outline.default.hex}}',
  sel = '{{colors.primary_container.default.hex}}',
  on_sel = '{{colors.on_primary_container.default.hex}}',
}

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.box })
hl("FloatBorder", { fg = c.outline, bg = c.box })
hl("CursorLine", { bg = c.box })
hl("CursorLineNr", { fg = c.primary, bold = true })
hl("LineNr", { fg = c.outline })
hl("SignColumn", { bg = c.bg })
hl("Visual", { fg = c.on_sel, bg = c.sel })
hl("Search", { fg = c.bg, bg = c.tertiary })
hl("IncSearch", { fg = c.bg, bg = c.primary })
hl("MatchParen", { fg = c.primary, bold = true })
hl("Pmenu", { fg = c.fg, bg = c.box })
hl("PmenuSel", { fg = c.on_sel, bg = c.sel })
hl("StatusLine", { fg = c.fg, bg = c.box })
hl("StatusLineNC", { fg = c.dim, bg = c.box })
hl("WinSeparator", { fg = c.outline })
hl("Folded", { fg = c.dim, bg = c.box })
hl("Comment", { fg = c.outline, italic = true })
hl("String", { fg = c.tertiary })
hl("Constant", { fg = c.tertiary })
hl("Function", { fg = c.primary })
hl("Identifier", { fg = c.fg })
hl("Statement", { fg = c.secondary })
hl("Keyword", { fg = c.secondary })
hl("Type", { fg = c.primary })
hl("PreProc", { fg = c.secondary })
hl("Special", { fg = c.tertiary })
hl("Operator", { fg = c.dim })
hl("Error", { fg = c.err })
hl("DiagnosticError", { fg = c.err })
hl("DiagnosticWarn", { fg = c.tertiary })
hl("DiagnosticInfo", { fg = c.primary })
hl("DiagnosticHint", { fg = c.dim })
hl("DiffAdd", { bg = c.box_hi, fg = c.tertiary })
hl("DiffChange", { bg = c.box_hi, fg = c.primary })
hl("DiffDelete", { bg = c.box_hi, fg = c.err })
