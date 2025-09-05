vim.g.mapleader = "\\"

vim.opt.clipboard = 'unnamedplus'
vim.opt.history = 500
vim.opt.hidden = true
vim.opt.laststatus = 3
vim.opt.cmdheight = 1

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.showmatch = true
vim.opt.smartindent = true

vim.opt.backspace = "indent,eol,start"

vim.opt.list = true
vim.opt.listchars = {eol = '↵', trail = '~', nbsp = '␣'}

vim.opt.expandtab = true
vim.opt.smarttab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop= 4
vim.opt.wrap = true

vim.opt.shell = "zsh"

vim.opt.wildmode = "list:longest,list:full"
vim.opt.wildmenu = true
vim.opt.wildignorecase = true
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath("data") .. "/undo"
vim.opt.relativenumber = true

