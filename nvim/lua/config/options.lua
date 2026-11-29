-- Options are automatically loaded before lazy.nvim startup
-- Default options: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

vim.opt.relativenumber = false -- Relative line numbers
vim.opt.scrolloff = 12 -- Lines of context
vim.opt.colorcolumn = "160" -- Ruler

vim.opt.backup = false -- Don't store backup while overwriting the file
vim.opt.writebackup = false -- Don't store backup while overwriting the file
vim.opt.swapfile = false -- Use an SCM instead of swap files

-- Spell check English and Brazilian Portuguese; the pt files come from nix/home/modules/neovim.nix
vim.opt.spelllang = { "en", "pt_br" }

vim.opt.virtualedit = "block" -- Allow going past the end of line in visual block mode

-- for edgy: Default splitting will cause your main splits to jump when opening an edgebar.
vim.opt.splitkeep = "screen"

vim.g.deprecation_warnings = true
vim.g.snacks_animate = false

if vim.g.neovide then
  require("config.neovide")
end
