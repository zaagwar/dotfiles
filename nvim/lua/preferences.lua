vim.cmd(":tnoremap <Esc> <C-\\><C-n>")

-- Color preferences
vim.cmd([[colorscheme kanagawa-dragon]])

-- Transparent background
vim.api.nvim_set_hl(0, "Normal", { bg = 'none' })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = 'none' })

-- Tab width preferences
vim.cmd(":set shiftwidth=4")
vim.cmd(":set tabstop=4")
vim.cmd(":set noexpandtab")

-- Cursor and scrolling preferences
vim.cmd(":set ve=onemore")
vim.opt.scrolloff = 8
vim.opt.updatetime = 50
vim.cmd(":set mousemoveevent")

-- Horizontal and vertical rulers
vim.opt.colorcolumn = "80"
vim.cmd(":set relativenumber")
vim.cmd(":set number")

-- Copy and paste to and from system clipboard
vim.cmd(":set clipboard+=unnamed")

-- Maximum number of completion options
vim.cmd(":set pumheight=6")

-- Highlight when yanking text
vim.api.nvim_create_autocmd('TextYankPost', {
	group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})
