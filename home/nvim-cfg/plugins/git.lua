local map = vim.keymap.set

require("gitsigns").setup({
	on_attach = function(buf)
		local gs = require("gitsigns")
		local bmap = function(keys, fn, desc)
			map("n", keys, fn, { buffer = buf, desc = desc })
		end
		bmap("]h", function()
			gs.nav_hunk("next")
		end, "Next hunk")
		bmap("[h", function()
			gs.nav_hunk("prev")
		end, "Prev hunk")
		bmap("<leader>hs", gs.stage_hunk, "Stage hunk")
		bmap("<leader>hr", gs.reset_hunk, "Reset hunk")
		bmap("<leader>hS", gs.stage_buffer, "Stage buffer")
		bmap("<leader>hR", gs.reset_buffer, "Reset buffer")
		bmap("<leader>tb", gs.toggle_current_line_blame, "Toggle line blame")
		map("v", "<leader>hs", function()
			gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { buffer = buf, desc = "Stage selection" })
		map("v", "<leader>hr", function()
			gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { buffer = buf, desc = "Reset selection" })
		map({ "o", "x" }, "ih", gs.select_hunk, { buffer = buf, desc = "Select hunk" })
		bmap("<leader>hp", gs.preview_hunk, "Preview hunk")
		bmap("<leader>hb", function()
			gs.blame_line({ full = true })
		end, "Blame line")
	end,
})
require("diffview").setup({})
map("n", "<leader>gg", function()
	Snacks.lazygit()
end, { desc = "LazyGit" })
map("n", "<leader>gd", "<cmd>DiffviewOpen<cr>", { desc = "Diff view" })
map("n", "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", { desc = "File history" })
map("n", "<leader>gc", "<cmd>DiffviewClose<cr>", { desc = "Close diff view" })

require("toggleterm").setup({
	open_mapping = [[<C-\>]],
	direction = "float",
	float_opts = { border = "rounded" },
})
