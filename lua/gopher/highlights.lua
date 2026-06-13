-- gopher.nvim highlights
-- Maps the palette to Neovim's built-in, Treesitter, and popular plugin groups.
-- Philosophy (Tsoding / gruber-darker):
--   • Every color must earn its place. No rainbow soup.
--   • Keyword salience via yellow; strings via green; structure via Go blue.
--   • Comments are muted but still legible.
--   • Italics/bolds are opt-in per user config.

local M = {}

local function hl(c, cfg)
  -- Build a highlight definition table.
  -- c  = color table from palette
  -- cfg = user config (italics, transparent, etc.)
  local function italic(flag)
    return cfg.italics[flag] or nil
  end

  local t = {

    -- ─── Editor UI ─────────────────────────────────────────────────────────

    Normal        = { fg = c.fg,        bg = cfg.transparent and c.none or c.bg },
    NormalNC      = { fg = c.fg,        bg = cfg.transparent and c.none or c.bg_soft },
    NormalFloat   = { fg = c.fg,        bg = c.bg_soft },
    FloatBorder   = { fg = c.border,    bg = c.bg_soft },
    FloatTitle    = { fg = c.blue,      bg = c.bg_soft, bold = true },

    ColorColumn   = { bg = c.bg_soft },
    Conceal       = { fg = c.fg_dim },
    CurSearch     = { fg = c.bg,        bg = c.yellow, bold = true },
    Cursor        = { reverse = true },
    CursorColumn  = { bg = c.bg_sel },
    CursorLine    = { bg = c.bg_sel },
    CursorLineNr  = { fg = c.yellow,    bold = true },
    DiffAdd       = { fg = c.added,     bg = c.bg },
    DiffChange    = { fg = c.changed,   bg = c.bg },
    DiffDelete    = { fg = c.removed,   bg = c.bg },
    DiffText      = { fg = c.changed,   bg = c.bg_soft, bold = true },
    Directory     = { fg = c.blue,      bold = true },
    EndOfBuffer   = { fg = c.fg_dim },
    ErrorMsg      = { fg = c.red,       bold = true },
    FoldColumn    = { fg = c.fg_dim,    bg = cfg.transparent and c.none or c.bg },
    Folded        = { fg = c.fg_muted,  bg = c.bg_soft, italic = italic("comments") },
    IncSearch     = { fg = c.bg,        bg = c.yellow },
    LineNr        = { fg = c.fg_dim },
    MatchParen    = { fg = c.yellow,    bg = c.bg_sel, bold = true },
    ModeMsg       = { fg = c.fg_bright, bold = true },
    MoreMsg       = { fg = c.green,     bold = true },
    NonText       = { fg = c.fg_dim },
    Pmenu         = { fg = c.fg,        bg = c.bg_soft },
    PmenuSbar     = { bg = c.bg_hl },
    PmenuSel      = { fg = c.bg,        bg = c.blue,    bold = true },
    PmenuThumb    = { bg = c.blue_dim },
    Question      = { fg = c.blue },
    QuickFixLine  = { bg = c.bg_sel,    bold = true },
    Search        = { fg = c.bg,        bg = c.blue },
    SignColumn    = { fg = c.fg_dim,    bg = cfg.transparent and c.none or c.bg },
    SpecialKey    = { fg = c.fg_dim },
    SpellBad      = { undercurl = true, sp = c.red },
    SpellCap      = { undercurl = true, sp = c.blue },
    SpellLocal    = { undercurl = true, sp = c.green },
    SpellRare     = { undercurl = true, sp = c.yellow },
    StatusLine    = { fg = c.fg_bright, bg = c.bg_soft },
    StatusLineNC  = { fg = c.fg_muted,  bg = c.bg_soft },
    Substitute    = { fg = c.bg,        bg = c.orange },
    TabLine       = { fg = c.fg_muted,  bg = c.bg_soft },
    TabLineFill   = { bg = c.bg_hard },
    TabLineSel    = { fg = c.fg_bright, bg = c.bg,     bold = true },
    Title         = { fg = c.blue,      bold = true },
    Visual        = { bg = c.bg_sel },
    VisualNOS     = { bg = c.bg_sel },
    WarningMsg    = { fg = c.orange,    bold = true },
    Whitespace    = { fg = c.fg_dim },
    WildMenu      = { fg = c.bg,        bg = c.blue },
    WinSeparator  = { fg = c.border },

    -- ─── Syntax (classic vim groups) ─────────────────────────────────────
    -- Gruber-darker philosophy: yellow = keyword, green = string,
    -- blue = identifier/function, quartz = type/constant, brown = comment.

    Comment       = { fg = c.fg_muted, italic = italic("comments") },
    Constant      = { fg = c.amber },
    String        = { fg = c.green },
    Character     = { fg = c.green },
    Number        = { fg = c.amber },
    Boolean       = { fg = c.yellow },
    Float         = { fg = c.amber },

    Identifier    = { fg = c.fg_bright },
    ["Function"]  = { fg = c.blue,      italic = italic("functions") },

    Statement     = { fg = c.yellow,    bold = false },
    Conditional   = { fg = c.yellow,    bold = true,  italic = italic("keywords") },
    Repeat        = { fg = c.yellow,    bold = true,  italic = italic("keywords") },
    Label         = { fg = c.yellow },
    Operator      = { fg = c.fg },
    Keyword       = { fg = c.yellow,    italic = italic("keywords") },
    Exception     = { fg = c.red,       italic = italic("keywords") },

    PreProc       = { fg = c.quartz },
    Include       = { fg = c.blue_dim },
    Define        = { fg = c.yellow },
    Macro         = { fg = c.wisteria },
    PreCondit     = { fg = c.yellow_dim },

    Type          = { fg = c.blue_bright },
    StorageClass  = { fg = c.yellow },
    Structure     = { fg = c.blue_bright },
    Typedef       = { fg = c.blue_bright },

    Special       = { fg = c.lilac },
    SpecialChar   = { fg = c.lilac },
    Tag           = { fg = c.blue },
    Delimiter     = { fg = c.fg_muted },
    SpecialComment= { fg = c.quartz,    italic = italic("comments") },
    Debug         = { fg = c.orange },

    Underlined    = { underline = true },
    Ignore        = { fg = c.fg_dim },
    Error         = { fg = c.red,       bold = true },
    Todo          = { fg = c.yellow,    bg = c.bg_soft, bold = true },

    -- ─── Treesitter ───────────────────────────────────────────────────────

    -- Identifiers
    ["@variable"]              = { fg = c.fg,           italic = italic("variables") },
    ["@variable.builtin"]      = { fg = c.blue_dim,     italic = italic("variables") },
    ["@variable.parameter"]    = { fg = c.fg },
    ["@variable.member"]       = { fg = c.fg_bright },

    -- Literals
    ["@string"]                = { fg = c.green },
    ["@string.regex"]          = { fg = c.green,        italic = true },
    ["@string.escape"]         = { fg = c.lilac },
    ["@string.special"]        = { fg = c.lilac },
    ["@character"]             = { fg = c.green },
    ["@number"]                = { fg = c.amber },
    ["@float"]                 = { fg = c.amber },
    ["@boolean"]               = { fg = c.yellow },

    -- Functions
    ["@function"]              = { fg = c.blue,         italic = italic("functions") },
    ["@function.builtin"]      = { fg = c.blue_bright,  italic = italic("functions") },
    ["@function.call"]         = { fg = c.blue },
    ["@function.macro"]        = { fg = c.wisteria },
    ["@method"]                = { fg = c.blue,         italic = italic("functions") },
    ["@method.call"]           = { fg = c.blue },
    ["@constructor"]           = { fg = c.blue_bright },

    -- Keywords
    ["@keyword"]               = { fg = c.yellow,       italic = italic("keywords") },
    ["@keyword.function"]      = { fg = c.yellow,       italic = italic("keywords") },
    ["@keyword.operator"]      = { fg = c.yellow },
    ["@keyword.return"]        = { fg = c.yellow,       italic = italic("keywords") },
    ["@keyword.import"]        = { fg = c.blue_dim },
    ["@keyword.conditional"]   = { fg = c.yellow,       bold = true },
    ["@keyword.repeat"]        = { fg = c.yellow,       bold = true },
    ["@keyword.exception"]     = { fg = c.red },

    -- Types
    ["@type"]                  = { fg = c.blue_bright },
    ["@type.builtin"]          = { fg = c.blue },
    ["@type.definition"]       = { fg = c.blue_bright },
    ["@type.qualifier"]        = { fg = c.yellow },

    -- Comments
    ["@comment"]               = { fg = c.fg_muted,     italic = italic("comments") },
    ["@comment.documentation"] = { fg = c.green_dim,    italic = italic("comments") },
    ["@comment.error"]         = { fg = c.red,          bold = true },
    ["@comment.warning"]       = { fg = c.orange,       bold = true },
    ["@comment.todo"]          = { fg = c.yellow,       bold = true },
    ["@comment.note"]          = { fg = c.blue,         bold = true },

    -- Modules / namespaces
    ["@module"]                = { fg = c.blue_bright },
    ["@namespace"]             = { fg = c.blue_bright },

    -- Operators / punctuation
    ["@operator"]              = { fg = c.fg },
    ["@punctuation.bracket"]   = { fg = c.fg_muted },
    ["@punctuation.delimiter"] = { fg = c.fg_muted },
    ["@punctuation.special"]   = { fg = c.lilac },

    -- Constants
    ["@constant"]              = { fg = c.amber },
    ["@constant.builtin"]      = { fg = c.amber,        bold = true },
    ["@constant.macro"]        = { fg = c.wisteria },

    -- Attributes / decorators
    ["@attribute"]             = { fg = c.quartz },
    ["@property"]              = { fg = c.fg_bright },

    -- Markup (markdown, etc.)
    ["@markup.heading"]        = { fg = c.blue,         bold = true },
    ["@markup.link"]           = { fg = c.blue,         underline = true },
    ["@markup.link.label"]     = { fg = c.green },
    ["@markup.raw"]            = { fg = c.green },
    ["@markup.italic"]         = { italic = true },
    ["@markup.bold"]           = { bold = true },
    ["@markup.strikethrough"]  = { strikethrough = true },
    ["@markup.list"]           = { fg = c.yellow },

    -- Tags (HTML/JSX)
    ["@tag"]                   = { fg = c.blue },
    ["@tag.attribute"]         = { fg = c.yellow },
    ["@tag.delimiter"]         = { fg = c.fg_muted },

    -- Diff
    ["@diff.plus"]             = { fg = c.added },
    ["@diff.minus"]            = { fg = c.removed },
    ["@diff.delta"]            = { fg = c.changed },

    -- ─── LSP Semantic Tokens ──────────────────────────────────────────────

    ["@lsp.type.class"]        = { link = "@type" },
    ["@lsp.type.comment"]      = { link = "@comment" },
    ["@lsp.type.decorator"]    = { link = "@attribute" },
    ["@lsp.type.enum"]         = { link = "@type" },
    ["@lsp.type.enumMember"]   = { link = "@constant" },
    ["@lsp.type.event"]        = { fg = c.blue },
    ["@lsp.type.function"]     = { link = "@function" },
    ["@lsp.type.interface"]    = { fg = c.blue_bright, italic = true },
    ["@lsp.type.keyword"]      = { link = "@keyword" },
    ["@lsp.type.macro"]        = { link = "@function.macro" },
    ["@lsp.type.method"]       = { link = "@method" },
    ["@lsp.type.modifier"]     = { link = "@keyword" },
    ["@lsp.type.namespace"]    = { link = "@namespace" },
    ["@lsp.type.number"]       = { link = "@number" },
    ["@lsp.type.operator"]     = { link = "@operator" },
    ["@lsp.type.parameter"]    = { link = "@variable.parameter" },
    ["@lsp.type.property"]     = { link = "@property" },
    ["@lsp.type.string"]       = { link = "@string" },
    ["@lsp.type.struct"]       = { link = "@type" },
    ["@lsp.type.type"]         = { link = "@type" },
    ["@lsp.type.typeParameter"]= { fg = c.blue_bright, italic = true },
    ["@lsp.type.variable"]     = { link = "@variable" },

    ["@lsp.mod.deprecated"]    = { strikethrough = true },
    ["@lsp.mod.readonly"]      = { bold = true },

    -- ─── LSP Diagnostics ─────────────────────────────────────────────────

    DiagnosticError           = { fg = c.red },
    DiagnosticWarn            = { fg = c.orange },
    DiagnosticInfo            = { fg = c.blue },
    DiagnosticHint            = { fg = c.hint },
    DiagnosticOk              = { fg = c.green },

    DiagnosticVirtualTextError  = { fg = c.red_dim,  italic = true },
    DiagnosticVirtualTextWarn   = { fg = c.orange,   italic = true },
    DiagnosticVirtualTextInfo   = { fg = c.blue_dim, italic = true },
    DiagnosticVirtualTextHint   = { fg = c.hint,     italic = true },

    DiagnosticUnderlineError  = { undercurl = true, sp = c.red },
    DiagnosticUnderlineWarn   = { undercurl = true, sp = c.orange },
    DiagnosticUnderlineInfo   = { undercurl = true, sp = c.blue },
    DiagnosticUnderlineHint   = { undercurl = true, sp = c.hint },

    DiagnosticFloatingError   = { fg = c.red },
    DiagnosticFloatingWarn    = { fg = c.orange },
    DiagnosticFloatingInfo    = { fg = c.blue },
    DiagnosticFloatingHint    = { fg = c.hint },

    DiagnosticSignError       = { fg = c.red },
    DiagnosticSignWarn        = { fg = c.orange },
    DiagnosticSignInfo        = { fg = c.blue },
    DiagnosticSignHint        = { fg = c.hint },

    -- ─── Inlay Hints ─────────────────────────────────────────────────────

    LspInlayHint              = { fg = c.fg_dim,    bg = c.bg_soft,  italic = true },
    LspReferenceText          = { bg = c.bg_hl },
    LspReferenceRead          = { bg = c.bg_hl },
    LspReferenceWrite         = { bg = c.bg_hl,     bold = true },
    LspCodeLens               = { fg = c.fg_dim,    italic = true },
    LspSignatureActiveParameter = { fg = c.yellow,  bold = true },

    -- ─── Plugin integrations ──────────────────────────────────────────────

    -- Telescope
    TelescopeBorder           = { fg = c.border,    bg = c.bg_soft },
    TelescopeNormal           = { fg = c.fg,        bg = c.bg_soft },
    TelescopePromptBorder     = { fg = c.blue,      bg = c.bg_soft },
    TelescopePromptNormal     = { fg = c.fg_bright, bg = c.bg_soft },
    TelescopePromptPrefix     = { fg = c.blue,      bold = true },
    TelescopeResultsBorder    = { fg = c.border,    bg = c.bg_soft },
    TelescopePreviewBorder    = { fg = c.border,    bg = c.bg_soft },
    TelescopeSelection        = { fg = c.fg_bright, bg = c.bg_sel },
    TelescopeSelectionCaret   = { fg = c.blue,      bg = c.bg_sel },
    TelescopeMatching         = { fg = c.yellow,    bold = true },
    TelescopeTitle            = { fg = c.blue,      bold = true },

    -- mini.pick / mini.statusline
    MiniPickBorder            = { fg = c.border },
    MiniPickBorderText        = { fg = c.blue,      bold = true },
    MiniPickPrompt            = { fg = c.yellow },
    MiniPickCaret             = { fg = c.blue },
    MiniPickMatchCurrent      = { bg = c.bg_sel,    bold = true },
    MiniPickMatchMarked       = { fg = c.yellow },

    MiniStatuslineModeNormal  = { fg = c.bg,        bg = c.blue,    bold = true },
    MiniStatuslineModeInsert  = { fg = c.bg,        bg = c.green,   bold = true },
    MiniStatuslineModeVisual  = { fg = c.bg,        bg = c.yellow,  bold = true },
    MiniStatuslineModeReplace = { fg = c.bg,        bg = c.red,     bold = true },
    MiniStatuslineModeCommand = { fg = c.bg,        bg = c.amber,   bold = true },
    MiniStatuslineModeOther   = { fg = c.bg,        bg = c.wisteria,bold = true },
    MiniStatuslineFilename    = { fg = c.fg_bright, bg = c.bg_soft },
    MiniStatuslineDevinfo     = { fg = c.fg_muted,  bg = c.bg_soft },
    MiniStatuslineFileinfo    = { fg = c.fg_muted,  bg = c.bg_soft },
    MiniStatuslineInactive    = { fg = c.fg_dim,    bg = c.bg_soft },

    -- Git signs (gitsigns.nvim)
    GitSignsAdd               = { fg = c.added },
    GitSignsChange            = { fg = c.changed },
    GitSignsDelete            = { fg = c.removed },
    GitSignsAddNr             = { fg = c.added },
    GitSignsChangeNr          = { fg = c.changed },
    GitSignsDeleteNr          = { fg = c.removed },
    GitSignsAddLn             = { bg = c.bg_soft },
    GitSignsChangeLn          = { bg = c.bg_soft },

    -- Nvim-tree / neo-tree
    NvimTreeNormal            = { fg = c.fg,        bg = c.bg_hard },
    NvimTreeNormalNC          = { fg = c.fg_muted,  bg = c.bg_hard },
    NvimTreeFolderIcon        = { fg = c.blue },
    NvimTreeFolderName        = { fg = c.blue },
    NvimTreeOpenedFolderName  = { fg = c.blue,      bold = true },
    NvimTreeRootFolder        = { fg = c.blue_dim,  bold = true },
    NvimTreeExecFile          = { fg = c.green,     bold = true },
    NvimTreeGitDirty          = { fg = c.changed },
    NvimTreeGitNew            = { fg = c.added },
    NvimTreeGitDeleted        = { fg = c.removed },
    NvimTreeSpecialFile       = { fg = c.yellow },
    NvimTreeWinSeparator      = { fg = c.border },
    NvimTreeIndentMarker      = { fg = c.fg_dim },

    -- oil.nvim
    OilDir                    = { fg = c.blue,      bold = true },
    OilFile                   = { fg = c.fg },
    OilLink                   = { fg = c.yellow,    italic = true },
    OilSocket                 = { fg = c.wisteria },
    OilPipe                   = { fg = c.amber },

    -- Blink.cmp / nvim-cmp completion
    CmpItemAbbr               = { fg = c.fg },
    CmpItemAbbrDeprecated     = { fg = c.fg_dim,    strikethrough = true },
    CmpItemAbbrMatch          = { fg = c.yellow,    bold = true },
    CmpItemAbbrMatchFuzzy     = { fg = c.yellow },
    CmpItemKindText           = { fg = c.fg_muted },
    CmpItemKindMethod         = { fg = c.blue },
    CmpItemKindFunction       = { fg = c.blue },
    CmpItemKindConstructor    = { fg = c.blue_bright },
    CmpItemKindField          = { fg = c.fg_bright },
    CmpItemKindVariable       = { fg = c.fg },
    CmpItemKindClass          = { fg = c.blue_bright },
    CmpItemKindInterface      = { fg = c.blue_bright },
    CmpItemKindModule         = { fg = c.blue_dim },
    CmpItemKindProperty       = { fg = c.fg_bright },
    CmpItemKindKeyword        = { fg = c.yellow },
    CmpItemKindSnippet        = { fg = c.wisteria },
    CmpItemKindColor          = { fg = c.lilac },
    CmpItemKindFile           = { fg = c.blue },
    CmpItemKindFolder         = { fg = c.blue },
    CmpItemKindEnum           = { fg = c.amber },
    CmpItemKindEnumMember     = { fg = c.amber },
    CmpItemKindConstant       = { fg = c.amber },
    CmpItemKindStruct         = { fg = c.blue_bright },
    CmpItemKindTypeParameter  = { fg = c.blue_bright },

    -- Which-key
    WhichKey                  = { fg = c.blue },
    WhichKeyGroup             = { fg = c.yellow },
    WhichKeyDesc              = { fg = c.fg },
    WhichKeySeperator         = { fg = c.fg_dim },
    WhichKeyBorder            = { fg = c.border },
    WhichKeyFloat             = { bg = c.bg_soft },

    -- Indent blankline
    IblIndent                 = { fg = c.fg_dim },
    IblScope                  = { fg = c.blue_dim },

    -- Lualine (can be set via theme table; this covers highlight groups)
    -- Marks / bookmarks
    MarkSignHL                = { fg = c.yellow,    bold = true },
    MarkSignNumHL             = { fg = c.yellow },

    -- Terminal colors override
    -- (set via vim.g.terminal_color_N in setup, not hl groups)

    -- Neogit
    NeogitBranch              = { fg = c.blue },
    NeogitRemote              = { fg = c.yellow },
    NeogitHunkHeader          = { bg = c.bg_hl,     bold = true },
    NeogitHunkHeaderHighlight = { fg = c.blue,      bg = c.bg_hl, bold = true },
    NeogitDiffContextHighlight= { bg = c.bg_soft },
    NeogitDiffDeleteHighlight = { fg = c.removed },
    NeogitDiffAddHighlight    = { fg = c.added },
    NeogitCommitViewHeader    = { fg = c.blue,      bold = true },

    -- Hop.nvim / leap.nvim
    HopNextKey                = { fg = c.yellow,    bold = true },
    HopNextKey1               = { fg = c.blue,      bold = true },
    HopNextKey2               = { fg = c.blue_dim },
    HopUnmatched              = { fg = c.fg_dim },
    LeapMatch                 = { fg = c.bg,        bg = c.yellow,  bold = true },
    LeapLabelPrimary          = { fg = c.bg,        bg = c.blue,    bold = true },
    LeapLabelSecondary        = { fg = c.bg,        bg = c.blue_dim },

    -- mini.hipatterns
    MiniHipatternsFixme       = { fg = c.bg,        bg = c.red,     bold = true },
    MiniHipatternsHack        = { fg = c.bg,        bg = c.orange,  bold = true },
    MiniHipatternsTodo        = { fg = c.bg,        bg = c.yellow,  bold = true },
    MiniHipatternsNote        = { fg = c.bg,        bg = c.blue,    bold = true },
  }

  return t
end

function M.apply(palette, cfg)
  local groups = hl(palette, cfg)
  for name, def in pairs(groups) do
    vim.api.nvim_set_hl(0, name, def)
  end
end

return M
