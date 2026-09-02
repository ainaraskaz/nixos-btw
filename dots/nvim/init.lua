vim.g.mapleader = " "
--see where im at
vim.o.cursorline = true
vim.o.cursorlineopt = "number,screenline"
vim.o.number = true
vim.o.relativenumber = true

--disable wrap
vim.o.wrap = false
--keep the cursor in the middle

vim.o.scrolloff = 99
--tabs are 2 instead of 4
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2

--makes it that i can yank and paste from neovim
vim.o.clipboard = "unnamedplus"
vim.o.undofile = true
--makes it that it auto indents
vim.o.autoindent = true
vim.o.copyindent = true
vim.o.breakindent = true

--enable mouse
vim.o.mouse = "a"

--search and replace stuff
vim.o.ignorecase = true
vim.o.smartcase = true
vim.gdefault = true

vim.o.signcolumn = "yes"

vim.o.swapfile = false

--no command line by default
vim.o.cmdheight = 0

--default neovim colorscheme
vim.cmd.colorscheme("wildcharm")

vim.cmd.packadd("nvim.undotree")
vim.cmd.packadd("nvim.difftool")

require("config.autocmds")
require("config.keymaps")
require("config.lsps")
require("plugins.noconfig")
require("plugins.treesitter")
require("plugins.mini")
require("plugins.conform")
require("plugins.blink")
