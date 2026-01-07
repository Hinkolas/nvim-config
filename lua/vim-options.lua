vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set expandtab")

vim.opt.swapfile = false

vim.wo.number = true
vim.wo.relativenumber = true

vim.g.mapleader = " "

-- Move line/selection up or down by one line
vim.keymap.set('n', '<C-k>', ':move-2<CR>', { noremap = true })
vim.keymap.set('n', '<C-j>', ':move+1<CR>', { noremap = true })
