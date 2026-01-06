vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("keymaps")
require("plugins")
require("lsp")

-- Базовые настройки
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"
vim.opt.updatetime = 200
vim.opt.signcolumn = "yes"