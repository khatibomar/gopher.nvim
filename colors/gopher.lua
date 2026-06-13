-- colors/gopher.lua
-- Neovim colorscheme entry point.
-- Triggered by: vim.cmd("colorscheme gopher")
-- Applies setup defaults if M.setup() was not called explicitly.

local ok, gopher = pcall(require, "gopher")
if not ok then
  vim.notify("gopher.nvim: failed to load module", vim.log.levels.ERROR)
  return
end

-- Only call setup with defaults if the user hasn't already called it
-- (M._config is always set by setup, including the initial require)
gopher.colorscheme()
