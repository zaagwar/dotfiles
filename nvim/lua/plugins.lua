vim.cmd [[packadd packer.nvim]]

-- Bootstrap the plugin manager (packer)
return require('packer').startup(function(use)
	use 'wbthomason/packer.nvim'

	-- Fuzzy finder
	use {
		'nvim-telescope/telescope.nvim',
		requires = 'nvim-lua/plenary.nvim'
	}

	-- Actions
	use { 'echasnovski/mini.surround' }

	-- Colorschemes
	use { 'rebelot/kanagawa.nvim' }

	-- Language parsers and highlighters
	use {
		'nvim-treesitter/nvim-treesitter',
		run = ':TSUpdate'
	}
	use { 'nvim-treesitter/playground' }

	-- LSP
	use { 'saghen/blink.lib' }
	use { 'neovim/nvim-lspconfig' }

	--use { 'nvim-java/nvim-java' }

	-- Buffers
	use {
		'akinsho/bufferline.nvim',
		tag = "*",
		requires = 'nvim-tree/nvim-web-devicons'
	}

	-- Status bar
	use {
		'nvim-lualine/lualine.nvim',
		requires = 'nvim-tree/nvim-web-devicons'
	}

	-- Discord presence
	use { 'andweeb/presence.nvim' }

	-- Home page splashscreen
	use {
		"startup-nvim/startup.nvim",
		requires = {
			"nvim-telescope/telescope.nvim",
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-file-browser.nvim"
		},
	}

	-- Code auto-completion and snippets
	use { 'hrsh7th/vim-vsnip'       }
	use { 'hrsh7th/vim-vsnip-integ' }
	use { 'hrsh7th/cmp-nvim-lsp'    }
	use { 'hrsh7th/cmp-buffer'      }
	use { 'hrsh7th/cmp-path'        }
	use { 'hrsh7th/cmp-cmdline'     }
	use { 'hrsh7th/nvim-cmp'        }
end)
