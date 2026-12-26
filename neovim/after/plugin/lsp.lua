-- LSP Configuration & Plugins
require("fidget").setup({})
require("lazydev").setup({
	library = {
		-- See the configuration section for more details Load luvit types
		-- when the `vim.uv` word is found
		{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
	},
})

vim.lsp.enable({
	"gleam",
	"gopls",
	"lua_ls",
	"ruff",
	"rust_analyzer",
	"taplo",
	"terraformls",
	"ty",
})
