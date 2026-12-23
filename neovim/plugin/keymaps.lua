vim.keymap.set("n", "<C-s>", vim.cmd.update, { desc = "Save changes to a file" })
vim.keymap.set("n", "<Esc>", function()
	vim.cmd.nohlsearch()
	local namespace = vim.api.nvim_create_namespace("nvim.multicursor")
	vim.api.nvim_buf_clear_namespace(0, namespace, 0, -1)
end, { desc = "Clear highlight and multicursors" })
vim.keymap.set("n", "<leader>cc", vim.cmd.cclose, { desc = "Close quickfix list" })
vim.keymap.set("n", "<leader>co", vim.cmd.copen, { desc = "Open quickfix list" })
vim.keymap.set("n", "N", "Nzz", { desc = "Center screen when searching" })
vim.keymap.set("n", "n", "nzz", { desc = "Center screen when searching" })
vim.keymap.set(
	"x",
	"*",
	[[y/\V<C-r>=escape(@",'/\')<CR><CR>]],
	{ desc = "Search for visual selection" }
)
vim.keymap.set(
	"x",
	"<Leader>/",
	[[y:<C-U>execute 'grep -F ' .. shellescape(@", v:true)<CR>]],
	{ silent = true, desc = "Grep for visual selection" }
)

-- Plus register yank/paste
vim.keymap.set(
	{ "n", "o", "s", "v" },
	"<leader>y",
	'"+y',
	{ desc = "Yank text into the + register" }
)
vim.keymap.set(
	{ "n", "o", "s", "v" },
	"<leader>p",
	'"+p',
	{ desc = "Put the text from the + register after the cursor" }
)
vim.keymap.set(
	{ "n", "o", "s", "v" },
	"<leader><s-p>",
	'"+<s-p>',
	{ desc = "Put the text from the + register before the cursor" }
)

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit
-- easier for people to discover. Otherwise, you normally need to press
-- <C-\><C-n>, which is not what someone will guess without a bit more
-- experience.
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Disable arrow keys in normal, insert and visual modes
vim.keymap.set({ "n", "i", "v" }, "<up>", "<Nop>", { desc = "Disable arrow keys" })
vim.keymap.set({ "n", "i", "v" }, "<down>", "<Nop>", { desc = "Disable arrow keys" })
vim.keymap.set({ "n", "i", "v" }, "<left>", "<Nop>", { desc = "Disable arrow keys" })
vim.keymap.set({ "n", "i", "v" }, "<right>", "<Nop>", { desc = "Disable arrow keys" })

vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half screen up and center" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half screen down and center" })
-- Keybinds to make split navigation easier. Use CTRL+<hjkl> to switch between
-- windows
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set(
	"n",
	"<leader>w",
	"<C-w>",
	{ desc = "Start window commands with <leader>w" }
)

-- LSP
vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, { desc = "Rename all references" })
vim.keymap.set(
	"n",
	"<leader>a",
	vim.lsp.buf.code_action,
	{ desc = "Select a code action" }
)
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "gsd", function()
	vim.cmd.vsplit()
	vim.lsp.buf.definition()
end, { desc = "Go to definition in a split" })
vim.keymap.set("n", "<leader>s", function()
	if next(vim.lsp.get_clients({ bufnr = 0 })) then
		vim.lsp.buf.document_symbol()
	end
end, { desc = "Document symbols" })
vim.keymap.set(
	"n",
	"<leader>S",
	vim.lsp.buf.workspace_symbol,
	{ desc = "Workspace symbols" }
)

-- Move text up and down
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Open in split
vim.keymap.set("n", "gsf", "<C-w>vgf", { desc = "Go to file in a split" })

-- Search
vim.keymap.set("n", "<Leader>/", ":grep ", { desc = "Grep" })

-- Find and buffer navigation
vim.keymap.set("n", "<Leader>f", ":find ", { desc = "Find file" })
vim.keymap.set("n", "<Leader>b", ":buffer ", { desc = "Switch buffer" })
vim.keymap.set("n", "<Leader>h", ":help ", { desc = "Help" })
vim.keymap.set("n", "<Leader>j", vim.cmd.jumps, { desc = "List jumps" })
vim.keymap.set("n", "<Leader>?", "q:", { desc = "Command-line window" })

-- Diagnostics
vim.keymap.set("n", "<Leader>d", function()
	vim.diagnostic.setloclist({ open = true })
end, { desc = "Document diagnostics" })
vim.keymap.set("n", "<Leader>D", function()
	vim.diagnostic.setqflist({ open = true })
end, { desc = "Workspace diagnostics" })

-- <C-v> in cmdline: open :find, :buffer, :help in a vertical split.
local vert_replacements = {
	find = "vert sfind",
	buffer = "vert sbuffer",
	help = "vert help",
}

vim.keymap.set("c", "<C-v>", function()
	if vim.fn.getcmdtype() ~= ":" then
		return "<C-v>"
	end
	local line = vim.fn.getcmdline()
	for cmd, vert_cmd in pairs(vert_replacements) do
		if line:match("^%s*" .. cmd .. "%s") then
			local new_line =
				line:gsub("^(%s*)" .. cmd .. "%s", "%1" .. vert_cmd .. " ", 1)
			return "<C-U>" .. new_line .. "<CR>"
		end
	end
	return "<C-v>"
end, { expr = true, desc = "Open in vertical split from cmdline" })

-- Re-open last command pre-filled for editing
vim.keymap.set("n", "<Leader>'", function()
	vim.fn.feedkeys(":" .. vim.fn.histget(":"), "tn")
end, { silent = true, desc = "Resume last command" })
