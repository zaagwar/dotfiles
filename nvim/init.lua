require 'keybinds'     -- Custom keybinds
require 'preferences'  -- Personal preferences
require 'plugins'      -- Plugin manager

require 'mini.surround'.setup()

-- Buffer bar configuration
require 'bufferline'.setup {
	options = {
		hover = {
			enabled = true,
			delay = 0,
			reveal = { 'close' }
		},
		indicator = {
			style = 'underline'
		},
		separator_style = 'thin'
	}
}

-- Status bar configuration
require 'lualine'.setup {
	options = {
		theme = 'iceberg_dark',
		component_separators = { left = nil, right = nil},
		section_separators = { left = nil, right = nil},
	},
	sections = {
		lualine_a = {'mode'},
		lualine_b = {'branch', 'diff', 'diagnostics'},
		lualine_c = {'filename'},
		lualine_x = {'filetype'},
		lualine_y = {'location'},
		lualine_z = {}
	},
}

-- Treesitter configuration
require 'nvim-treesitter.configs'.setup {
	ensure_installed = {
		"c", "ada", "cpp", "rust", "fortran", "bash",
		"cmake", "make", "lua", "python", "markdown",
		"linkerscript", "java", "javascript"
	},

	sync_install = false,
	auto_install = true,

	highlight = {
		enable = true,
		additional_vim_regex_highlighting = false
	}
}

-- Discord presence configuration
require 'presence'.setup {
	-- General options
	auto_update         = true,
	neovim_image_text   = "Neovim",
	main_image          = "file",
	log_level           = nil,
	debounce_timeout    = 10,
	enable_line_number  = false,
	blacklist           = {},
	buttons             = true,
	file_assets         = {},
	show_time           = true,

	-- Rich Presence text options
	editing_text        = "Editing %s",
	file_explorer_text  = "Browsing %s",
	git_commit_text     = "Committing changes",
	plugin_manager_text = "Managing plugins",
	reading_text        = "Reading %s",
	workspace_text      = "Working on %s",
	line_number_text    = "Line %s out of %s",
}

-- Splashscreen configuration
require 'startup'.setup(
	{ theme = 'evil' }
)

-- LSP
local servers = {
	'lua_ls',
	'clangd',
	'fortls',
	'rust_analyzer',
	'jdtls'
}

vim.lsp.enable(servers)
vim.lsp.config['clangd'] = { cmd = { '/bin/clangd', '--enable-config' }}

-- Code auto-completion and snippets
vim.cmd(":set completeopt=menu,menuone,noselect")
local cmp = require 'cmp'
cmp.setup({
	preselect = cmp.PreselectMode.None,

	mapping = cmp.mapping.preset.insert({
		['<C-b>'] = cmp.mapping.scroll_docs(-4),
		['<C-f>'] = cmp.mapping.scroll_docs(4),
		['<C-Space>'] = cmp.mapping.complete(),
		['<C-e>'] = cmp.mapping.abort(),
		['<CR>'] = cmp.mapping.confirm({ select = false }),
	}),
    sources = cmp.config.sources(
		{ { name = 'nvim_lsp' } },
		{ { name = 'buffer' } }
	),
  })
