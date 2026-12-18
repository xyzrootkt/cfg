vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		if pcall(vim.treesitter.start, ev.buf) then
			vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})

-- Treesitter text objects (af/if/ac/ic/al/il) are provided through mini.ai
-- (see editor.lua), so there is a single, consistent set of a/i objects.
require("nvim-treesitter-textobjects").setup({ move = { set_jumps = true } })
local mv = require("nvim-treesitter-textobjects.move")
local map = vim.keymap.set
map({ "n", "x", "o" }, "]f", function()
	mv.goto_next_start("@function.outer", "textobjects")
end, { desc = "Next function" })
map({ "n", "x", "o" }, "[f", function()
	mv.goto_previous_start("@function.outer", "textobjects")
end, { desc = "Prev function" })
-- ]c / [c must keep working as "next/prev change" in diff mode (vimdiff, diffview).
map({ "n", "x", "o" }, "]c", function()
	if vim.wo.diff then
		vim.cmd.normal({ "]c", bang = true })
	else
		mv.goto_next_start("@class.outer", "textobjects")
	end
end, { desc = "Next class / change" })
map({ "n", "x", "o" }, "[c", function()
	if vim.wo.diff then
		vim.cmd.normal({ "[c", bang = true })
	else
		mv.goto_previous_start("@class.outer", "textobjects")
	end
end, { desc = "Prev class / change" })

require("nvim-ts-autotag").setup()

require("ufo").setup({
	provider_selector = function()
		return { "treesitter", "indent" }
	end,
})
map("n", "zR", require("ufo").openAllFolds, { desc = "Open all folds" })
map("n", "zM", require("ufo").closeAllFolds, { desc = "Close all folds" })
map("n", "zp", require("ufo").peekFoldedLinesUnderCursor, { desc = "Peek fold" })
