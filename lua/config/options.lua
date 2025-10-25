vim.g.mapleader = "\\"
vim.g.maplocalleader = "\\"

vim.o.number = true
vim.o.rnu = true
vim.o.undofile = true

vim.o.showmode = false

vim.o.breakindent = true
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.signcolumn = "yes:1"
vim.o.splitright = true
vim.o.splitbelow = true

vim.o.list = true
-- vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.listchars = { tab = ". ", trail = "·", nbsp = "␣" }

vim.o.inccommand = "split"
vim.o.cursorline = true

vim.o.confirm = true

vim.o.swapfile = false
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = 4

vim.o.winborder = "rounded"

vim.opt.formatoptions:remove("r")

vim.o.cmdheight = 0
