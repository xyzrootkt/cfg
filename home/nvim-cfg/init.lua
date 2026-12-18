-- Each module is loaded in isolation, so one broken file can't take down the rest.
for _, mod in ipairs({
	"options",
	"autocmds",
	"colors",
	"plugins.snacks",
	"plugins.ui",
	"plugins.treesitter",
	"plugins.completion",
	"plugins.lsp",
	"plugins.editor",
	"plugins.dap",
	"plugins.git",
	"plugins.keys",
}) do
	local ok, err = pcall(require, mod)
	if not ok then
		vim.schedule(function()
			vim.notify(("Failed to load %s:\n%s"):format(mod, err), vim.log.levels.ERROR)
		end)
	end
end
