-- gopher.nvim palette — Void variant
-- Philosophy: full monochromatic blue family.
-- Keywords, functions, and types all live in the cyan-blue spectrum —
-- only luminosity and saturation separate them. Zero hue noise.
-- Tsoding-style low clutter: comments nearly invisible, punctuation silent,
-- the blue family does all the structural work.

local M = {}

-- ─── The Void blue family ─────────────────────────────────────────────────────
--   Everything meaningful is some shade of this one hue.
--   Step down in brightness = step down in salience.
local void = {
  neon    = "#00D4FF",   -- keywords / control flow — the brightest, most salient
  gopher  = "#00ADD8",   -- functions / methods — canonical Gopher blue
  sky     = "#5DC9E2",   -- types / structs — one stop lighter, cooler
  ice     = "#7EEEFF",   -- constants, numbers, nil — luminous but not loud
  mist    = "#4ee096",   -- strings — shifted toward cyan-green to distinguish data
  deep    = "#007D9C",   -- imports, package names — subdued, structural
  abyss   = "#004d6e",   -- punctuation brackets — near-invisible, just there
  comment = "#3d7a8a",   -- comments — readable if you look, silent otherwise
}

-- ─── Surfaces — true black with blue-tinted shadows ──────────────────────────
local dark = {
  bg_hard   = "#0a0c0e",   -- gutter, sidebar — pure void
  bg        = "#0e1419",   -- main editor surface
  bg_soft   = "#111d24",   -- floats, popups
  bg_sel    = "#0a2230",   -- cursor line / visual selection
  bg_hl     = "#0d2a3a",   -- search match highlight
  border    = "#133040",   -- window separators

  -- Foreground tiers — all tinted toward the blue family
  fg_dim    = "#2e4a58",   -- line numbers, listchars
  fg_muted  = "#5a8a9a",   -- secondary text, hints
  fg        = "#b8dde8",   -- normal text — cool white, slight teal
  fg_bright = "#e0f4ff",   -- identifiers, active text — almost white-blue
}

-- ─── Light surface — inverted, same hue family ───────────────────────────────
local light = {
  bg_hard   = "#d0eaf5",
  bg        = "#e8f6fc",
  bg_soft   = "#d8f0f8",
  bg_sel    = "#b8e4f4",
  bg_hl     = "#a0d8ee",
  border    = "#80c0d8",

  fg_dim    = "#6aacbf",
  fg_muted  = "#3a7a90",
  fg        = "#0a2030",
  fg_bright = "#050e18",
}

-- ─── Accent colors ────────────────────────────────────────────────────────────
-- Void is monochromatic for syntax. Diagnostics/git still use semantic colors
-- so errors and warnings are never ambiguous.
local accent = {
  -- Monochromatic blue syntax family
  keyword     = void.neon,      -- "#00D4FF" — brightest blue: keywords
  keyword_dim = void.deep,      -- dim keyword variants (else, case…)
  fn          = void.gopher,    -- "#00ADD8" — functions
  fn_bright   = void.ice,       -- constructors, builtin fns
  type        = void.sky,       -- "#5DC9E2" — types, structs, interfaces
  constant    = void.ice,       -- "#7EEEFF" — nil, true, false, numbers
  string      = void.mist,      -- "#4ee096" — strings (cyan-green, data)
  string_dim  = "#2eaa66",      -- escape sequences inside strings
  import      = void.deep,      -- "#007D9C" — import paths
  comment     = void.comment,   -- "#3d7a8a" — comments
  punct       = void.abyss,     -- "#004d6e" — brackets, delimiters

  -- Keep purple for macros/special — one intentional hue break
  macro       = "#6a70c8",
  macro_dim   = "#4a50a0",

  -- Diagnostics — must be unambiguous even in the blue sea
  red         = "#e85555",
  red_dim     = "#a03030",
  orange      = "#d4783a",
  yellow_warn = "#c8aa30",      -- warnings (yellow, not in blue family)
  hint        = void.gopher,

  -- Git diff
  added       = "#2aaa66",
  removed     = "#c04040",
  changed     = "#c8883a",
}

-- ─── Public API ───────────────────────────────────────────────────────────────

function M.get(theme_name)
  local bg = (theme_name == "light") and light or dark
  return {
    -- surfaces
    bg_hard     = bg.bg_hard,
    bg          = bg.bg,
    bg_soft     = bg.bg_soft,
    bg_sel      = bg.bg_sel,
    bg_hl       = bg.bg_hl,
    border      = bg.border,
    -- foregrounds
    fg_dim      = bg.fg_dim,
    fg_muted    = bg.fg_muted,
    fg          = bg.fg,
    fg_bright   = bg.fg_bright,
    -- syntax accents
    yellow      = accent.keyword,      -- kept as 'yellow' for compat with highlights.lua
    yellow_dim  = accent.keyword_dim,
    green       = accent.string,
    green_dim   = accent.string_dim,
    blue        = accent.fn,
    blue_bright = accent.fn_bright,
    blue_dim    = accent.import,
    quartz      = accent.comment,
    amber       = accent.constant,
    wisteria    = accent.macro,
    lilac       = accent.macro_dim,
    -- diagnostics
    red         = accent.red,
    red_dim     = accent.red_dim,
    orange      = accent.orange,
    hint        = accent.hint,
    -- git
    added       = accent.added,
    removed     = accent.removed,
    changed     = accent.changed,
    -- extra Void-specific aliases
    keyword     = accent.keyword,
    type_col    = accent.type,
    punct       = accent.punct,
    -- convenience
    none        = "NONE",
  }
end

return M
