-- Leader
vim.g.mapleader = " "

-- Telescope
local telescope = require('telescope.builtin')
vim.keymap.set("n", "<leader>ff", telescope.find_files)
vim.keymap.set("n", "<leader>fg", telescope.live_grep)

-- QOL
vim.keymap.set("n", "<CR>", "i")
vim.keymap.set("n", "<C-s>", ":w<CR>")
vim.keymap.set("n", ";", ":")
vim.keymap.set("i", "jk", "<ESC>")
vim.keymap.set("x", "p", "\"_dP")
vim.cmd("nnoremap <silent> <ESC> :noh<CR><ESC>")


-- Ignore
vim.keymap.set("n", "<PageUp>", "<nop>")
vim.keymap.set("n", "<PageDown>", "<nop>")
vim.keymap.set("i", "<PageUp>", "<nop>")
vim.keymap.set("i", "<PageDown>", "<nop>")
vim.keymap.set("n", "<S-PageDown>", "<nop>")
vim.keymap.set("n", "<S-PageUp>", "<nop>")
vim.keymap.set("i", "<S-PageDown>", "<nop>")
vim.keymap.set("i", "<S-PageUp>", "<nop>")
vim.keymap.set("n", "Q", "<nop>")

-- Move lines in visual mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Undo and redo
vim.keymap.set("n", ",", "u")
vim.keymap.set("n", ".", "<C-r>")

-- Line navigation
vim.keymap.set("n", "fh", "^")
vim.keymap.set("n", "fj", "100%")
vim.keymap.set("n", "fk", "gg")
vim.keymap.set("n", "fl", "$")
vim.keymap.set("n", "H", "^")
vim.keymap.set("n", "L", "$")

-- Buffer navigation
vim.keymap.set("n", "<tab>", ":bnext<CR>")
vim.keymap.set("n", "<S-tab>", ":bprev<CR>")
vim.keymap.set("n", "<leader>x", ":bd<CR>")
