-- Collection of various small independent plugins/modules
for module, opts in pairs({
	cmdline = {
		autocorrect = { enable = false },
		autopeek = { enable = false },
	},
	completion = {},
	diff = {},
	git = {},
	icons = {},
	statusline = { use_icons = true },
	surround = {},
}) do
	require("mini." .. module).setup(opts)
end
