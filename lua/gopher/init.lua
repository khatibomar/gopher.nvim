-- gopher.nvim
-- A Neovim colorscheme inspired by the Go Gopher logo blue (#00ADD8)
-- and the Gruber-Darker philosophy of Tsoding (rexim):
--   purposeful coloring, minimal noise, dark-first.
--
-- Usage (in your config):
--   local gopher = require("gopher")
--   gopher.setup({
--     theme     = "dark",   -- "dark" | "light"
--     transparent = false,
--     italics = {
--       comments  = true,
--       keywords  = false,
--       functions = false,
--       strings   = false,
--       variables = false,
--     },
--   })
--   gopher.colorscheme()
--
-- Or simply: vim.cmd("colorscheme gopher")
-- (after the plugin is loaded; uses defaults)

local M = {}

-- ─── Default config ──────────────────────────────────────────────────────────

local defaults = {
  theme = "dark",          -- "dark" | "light"
  transparent = false,     -- remove background (keep terminal bg)
  italics = {
    comments  = true,      -- muted comments in italic — very readable
    keywords  = false,     -- keywords stay upright (gruber style)
    functions = false,
    strings   = false,
    variables = false,
  },
}

-- Module-level config, mutated by setup()
M._config = vim.deepcopy(defaults)

-- ─── Setup ───────────────────────────────────────────────────────────────────

function M.setup(opts)
  opts = opts or {}
  M._config = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts)
end

-- ─── Apply colorscheme ───────────────────────────────────────────────────────

function M.colorscheme()
  local cfg = M._config

  if vim.g.colors_name then
    vim.cmd("highlight clear")
  end
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
    vim.cmd("syntax enable")
  end

  vim.o.termguicolors = true
  vim.o.background    = (cfg.theme == "light") and "light" or "dark"
  vim.g.colors_name   = "gopher"

  local palette    = require("gopher.palette")
  local highlights = require("gopher.highlights")

  local c = palette.get(cfg.theme)

  -- Apply all highlight groups
  highlights.apply(c, cfg)

  -- ── Terminal colors (16 ANSI slots) ────────────────────────────────────
  -- Ordered so the palette is coherent in :term buffers.
  local term = (cfg.theme == "light")
    and {
      c.bg_hard,   -- 0  black
      c.red_dim,   -- 1  dark red
      c.green_dim, -- 2  dark green
      c.yellow_dim,-- 3  dark yellow
      c.blue_dim,  -- 4  dark blue
      c.wisteria,  -- 5  dark magenta
      c.blue_dim,  -- 6  dark cyan
      c.fg,        -- 7  light grey
      c.fg_dim,    -- 8  dark grey
      c.red,       -- 9  red
      c.green,     -- 10 green
      c.yellow,    -- 11 yellow
      c.blue,      -- 12 blue
      c.lilac,     -- 13 magenta
      c.hint,      -- 14 cyan
      c.fg_bright, -- 15 white
    }
    or {
      c.bg_hard,   -- 0  black
      c.red_dim,   -- 1  dark red
      c.green_dim, -- 2  dark green
      c.yellow_dim,-- 3  dark yellow
      c.blue_dim,  -- 4  dark blue
      c.wisteria,  -- 5  dark magenta
      c.blue_dim,  -- 6  dark cyan
      c.fg_muted,  -- 7  light grey
      c.fg_dim,    -- 8  dark grey
      c.red,       -- 9  red
      c.green,     -- 10 green
      c.yellow,    -- 11 yellow
      c.blue,      -- 12 blue (#00ADD8 — the Gopher)
      c.lilac,     -- 13 magenta
      c.hint,      -- 14 cyan
      c.fg_bright, -- 15 white
    }

  for i, color in ipairs(term) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

-- ─── Lualine theme ───────────────────────────────────────────────────────────

function M.lualine()
  local palette = require("gopher.palette")
  local c = palette.get(M._config.theme)

  local function mode_section(fg, bg)
    return { a = { fg = fg, bg = bg, gui = "bold" },
             b = { fg = c.fg,        bg = c.bg_soft },
             c = { fg = c.fg_muted,  bg = c.bg_hard } }
  end

  return {
    normal   = mode_section(c.bg, c.blue),
    insert   = mode_section(c.bg, c.green),
    visual   = mode_section(c.bg, c.yellow),
    replace  = mode_section(c.bg, c.red),
    command  = mode_section(c.bg, c.amber),
    terminal = mode_section(c.bg, c.wisteria),
    inactive = {
      a = { fg = c.fg_dim,    bg = c.bg_soft },
      b = { fg = c.fg_dim,    bg = c.bg_soft },
      c = { fg = c.fg_dim,    bg = c.bg_hard },
    },
  }
end

-- ─── Color access helper ─────────────────────────────────────────────────────

function M.colors()
  return require("gopher.palette").get(M._config.theme)
end

return M
