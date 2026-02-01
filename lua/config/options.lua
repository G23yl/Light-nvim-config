vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.g.autoformat = true

local opt = vim.opt

opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"
opt.cursorline = true
opt.mouse = "a"
opt.number = true
opt.relativenumber = true
opt.scrolloff = 4
opt.expandtab = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.ignorecase = true
opt.smartcase = true -- Don't ignore case with capitals
opt.smartindent = true -- Insert indents automatically
opt.smoothscroll = true
opt.termguicolors = true
opt.wrap = true
opt.hlsearch = true
opt.incsearch = true
opt.autoindent = true
opt.smartindent = true
vim.o.winborder = "rounded"

opt.completeopt = { "menu", "menuone", "noselect" }
opt.conceallevel = 0

opt.showmode = false
opt.showcmd = false
opt.cmdheight = 1
