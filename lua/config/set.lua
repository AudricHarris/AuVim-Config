-- set leader
vim.g.mapleader = " "

-- relative line numbers
vim.opt.nu = true
vim.opt.relativenumber = true

-- 4 space tabs
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth= 4
vim.opt.expandtab = true

-- no text wrapping
vim.opt.wrap = false

-- padding of 8 lines at top and bottom of screen when scrolling and not at EOF
vim.opt.scrolloff = 8

-- no highlighted search, yes incremental search
vim.opt.hlsearch = false
vim.opt.incsearch = true

-- better colors
vim.opt.termguicolors = true

-- fast update time
vim.opt.updatetime = 50

vim.opt.list = true

-- Configure spaces to show as dots and tabs to show with a tab/arrow symbol
vim.opt.listchars = {
	space = "·",
	tab = "⇥ ",
	trail = "·",
}

vim.cmd([[autocmd FileType * set noexpandtab]])

-- replace all occurrences of current word
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
