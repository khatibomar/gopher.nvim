# gopher.nvim

A Neovim colorscheme inspired by the **Go Gopher logo** (`#00ADD8`) and the
minimalist philosophy of **Tsoding's Gruber-Darker** theme.

Dark-first, but every color is chosen to work equally well on a light
background — only the surface values change.

<img width="2183" height="1234" alt="Image" src="https://github.com/user-attachments/assets/397a6d5b-df7e-4f50-a116-3254d4470445" />

---

## Philosophy

Borrowed directly from Gruber-Darker / Tsoding:

| Token        | Color        | Reasoning |
|-------------|--------------|-----------|
| Keywords     | Yellow       | High salience — control flow matters |
| Strings      | Green        | Data, not code |
| Functions    | Go Blue `#00ADD8` | The identity of this theme |
| Types        | Sky Blue     | Lighter variant of the Gopher |
| Comments     | Muted grey-blue | Readable, not distracting |
| Constants    | Amber/quartz | Warm, distinct from blue family |
| Macros       | Wisteria     | Purple, rare — earns attention |
| Errors/Diag  | Red          | Standard, unmistakable |

## Installation

### lazy.nvim

```lua
{
  "yourusername/gopher.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("gopher").setup({
      theme       = "dark",     -- "dark" | "light"
      transparent = false,
      italics = {
        comments  = true,
        keywords  = false,
        functions = false,
        strings   = false,
        variables = false,
      },
    })
    require("gopher").colorscheme()
  end,
}
```

### Or simply

```lua
vim.cmd("colorscheme gopher")
```

## Usage with Lualine

```lua
require("lualine").setup({
  options = {
    theme = require("gopher").lualine(),
  },
})
```

## Using from the template (`init.lua`)

```lua
local theme = require("gopher")
theme.setup({
  theme       = "dark",
  transparent = true,
  italics = {
    comments  = true,
    keywords  = true,
    functions = true,
    strings   = false,
    variables = true,
  },
})
theme.colorscheme()
```

## Accessing the palette

```lua
local c = require("gopher").colors()
-- c.blue  →  "#00ADD8"   (the Gopher)
-- c.yellow →  "#e8c84a"  (keywords)
-- c.green  →  "#5ec463"  (strings)
```

## Dark vs Light

The hue palette is **identical** between dark and light. Only the
background/foreground surfaces swap. This means your muscle memory for
"yellow = keyword, blue = function" is never broken when you switch.

---

*Based on the [datsfilipe/nvim-colorscheme-template](https://github.com/datsfilipe/nvim-colorscheme-template).*
