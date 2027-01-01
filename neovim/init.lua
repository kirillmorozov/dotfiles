-- Set <space> as the leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Skip unused builtin plugins
vim.g.loaded_gzip = 1
vim.g.loaded_matchit = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_tutor_mode_plugin = 1

local stable = vim.version.range("*") -- latest release tag
vim.pack.add({
	{
		src = "https://github.com/rose-pine/neovim",
		name = "rose-pine",
		version = stable,
	},
	{ src = "https://github.com/echasnovski/mini.nvim", version = stable },
	{ src = "https://github.com/stevearc/conform.nvim", version = stable },
	"https://github.com/ibhagwan/fzf-lua",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/kdheepak/lazygit.nvim",
	{ src = "https://github.com/neovim/nvim-lspconfig", version = stable },
	{ src = "https://github.com/j-hui/fidget.nvim", version = stable },
	{ src = "https://github.com/folke/lazydev.nvim", version = stable },
	{ src = "https://github.com/sQVe/sort.nvim", version = stable },
	"https://github.com/fei6409/log-highlight.nvim",
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{
		src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
		version = "main",
	},
	"https://github.com/folke/which-key.nvim",
})
