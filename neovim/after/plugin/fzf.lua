-- Fuzzy Finder (files, lsp, etc). Icons come from mini.icons, see mini.lua.
local fzf = require("fzf-lua")
fzf.setup({ "max-perf" })

-- Overrides the builtin fallbacks of plugin/keymaps.lua: after/plugin runs later.
local map = function(lhs, rhs, desc, mode)
	vim.keymap.set(mode or "n", lhs, rhs, { desc = desc })
end

map("gd", fzf.lsp_definitions, "Go to definition")
map("gsd", "<cmd>vsplit | FzfLua lsp_definitions<CR>", "Go to definition in a split")
map("grt", fzf.lsp_typedefs, "Go to type definition")
map("grr", fzf.lsp_references, "Go to references")
map("gri", fzf.lsp_implementations, "Goto implementation")
map("<Leader>a", fzf.lsp_code_actions, "Code actions")
map("<Leader>s", function()
	if vim.lsp.buf_is_attached(0) then
		fzf.lsp_document_symbols()
	else
		fzf.treesitter()
	end
end, "Document symbols")
map("<Leader>S", fzf.lsp_live_workspace_symbols, "Open workspace symbols")
map("<Leader>'", fzf.resume, "Opens the previous picker")
map("<Leader>/", fzf.live_grep, "Search for a string and get results live")
map("<Leader>/", function()
	vim.cmd('noautocmd normal! "vy')
	fzf.live_grep({ query = vim.fn.getreg("v") })
end, "Search for visual selection with live grep", "x")
map("<Leader>?", fzf.commands, "List available commands")
map("<Leader>b", fzf.buffers, "List open buffers")
map("<Leader>d", fzf.diagnostics_document, "List document diagnostics")
map("<Leader>D", fzf.diagnostics_workspace, "Workspace diagnostics")
map("<leader>f", fzf.files, "Search for files")
map("<leader>h", fzf.helptags, "List available help tags")
map("<leader>j", fzf.jumps, "List items from Vim's jumplist")
map("<Leader>q", fzf.quickfix, "Quickfix list")
