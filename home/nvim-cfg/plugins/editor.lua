local map = vim.keymap.set
local telescope = require("telescope")

require("inc_rename").setup({})
map("n", "<leader>rn", function()
	return ":IncRename " .. vim.fn.expand("<cword>")
end, { expr = true, desc = "Rename" })

require("trouble").setup({})
require("crates").setup({})
require("aerial").setup({ attach_mode = "global", backends = { "lsp", "treesitter", "markdown" } })
require("neogen").setup({ snippet_engine = "nvim" })

require("conform").setup({
	formatters_by_ft = {
		["_"] = { "trim_whitespace" },
		nix = { "alejandra" },
		lua = { "stylua" },
		c = { "clang_format" },
		cpp = { "clang_format" },
		rust = { "rustfmt" },
		zig = { "zigfmt" },
		go = { "gofumpt" },
		python = { "ruff_organize_imports", "ruff_format" },
		javascript = { "prettierd" },
		typescript = { "prettierd" },
		typescriptreact = { "prettierd" },
		gleam = { "gleam" },
		css = { "prettierd" },
		html = { "prettierd" },
		json = { "prettierd" },
		yaml = { "prettierd" },
		markdown = { "prettierd" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		toml = { "taplo" },
	},
	format_on_save = function(buf)
		if vim.g.autoformat == false or vim.b[buf].autoformat == false then
			return
		end
		return { timeout_ms = 1500, lsp_format = "fallback" }
	end,
})

require("cord").setup({})

map({ "n", "v" }, "<leader>cf", function()
	require("conform").format({ lsp_format = "fallback" })
end, { desc = "Format" })
map("n", "<leader>tf", function()
	vim.g.autoformat = vim.g.autoformat == false
	vim.notify("Format on save: " .. (vim.g.autoformat == false and "off" or "on"))
end, { desc = "Toggle format on save" })

require("lint").linters_by_ft = { sh = { "shellcheck" }, bash = { "shellcheck" } }
vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
	callback = function()
		require("lint").try_lint()
	end,
})

telescope.setup({
	defaults = {
		prompt_prefix = "   ",
		selection_caret = " ",
		sorting_strategy = "ascending",
		layout_config = { prompt_position = "top" },
		path_display = { "filename_first" },
		file_ignore_patterns = { "%.git/", "%.direnv/", "node_modules/", "target/", "result/" },
	},
	pickers = { find_files = { hidden = true } },
	extensions = { ["ui-select"] = { require("telescope.themes").get_dropdown() } },
})
pcall(telescope.load_extension, "fzf")
pcall(telescope.load_extension, "ui-select")

require("oil").setup({
	default_file_explorer = true,
	view_options = { show_hidden = true },
	skip_confirm_for_simple_edits = true,
	watch_for_changes = true,
	float = { padding = 4 },
})
map("n", "-", "<cmd>Oil<cr>", { desc = "Parent directory" })
map("n", "<leader>e", function()
	require("oil").toggle_float()
end, { desc = "File explorer" })

local harpoon = require("harpoon")
harpoon:setup()
map("n", "<leader>a", function()
	harpoon:list():add()
end, { desc = "Harpoon add" })
map("n", "<leader>m", function()
	harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon menu" })
for i = 1, 5 do
	map("n", "<leader>" .. i, function()
		harpoon:list():select(i)
	end, { desc = "Harpoon " .. i })
end

require("flash").setup({})
map({ "n", "x", "o" }, "s", function()
	require("flash").jump()
end, { desc = "Flash" })
map({ "n", "x", "o" }, "S", function()
	require("flash").treesitter()
end, { desc = "Flash treesitter" })

require("grug-far").setup({})
map("n", "<leader>sr", "<cmd>GrugFar<cr>", { desc = "Search & replace" })
map("n", "<leader>o", "<cmd>AerialToggle<cr>", { desc = "Symbols outline" })
map("n", "<leader>;", function()
	require("dropbar.api").pick()
end, { desc = "Pick breadcrumb" })

local ai = require("mini.ai")
ai.setup({
	n_lines = 500,
	custom_textobjects = {
		f = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
		c = ai.gen_spec.treesitter({ a = "@class.outer", i = "@class.inner" }),
		l = ai.gen_spec.treesitter({ a = "@loop.outer", i = "@loop.inner" }),
	},
})
require("mini.pairs").setup()
require("mini.splitjoin").setup()
require("mini.surround").setup({
	mappings = {
		add = "gsa",
		delete = "gsd",
		find = "gsf",
		find_left = "gsF",
		highlight = "gsh",
		replace = "gsr",
		update_n_lines = "gsn",
	},
})
require("todo-comments").setup({})
map("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next TODO" })
map("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Prev TODO" })

require("yanky").setup({})
pcall(telescope.load_extension, "yank_history")
map({ "n", "x" }, "p", "<Plug>(YankyPutAfter)")
map({ "n", "x" }, "P", "<Plug>(YankyPutBefore)")
map("n", "<C-p>", "<Plug>(YankyPreviousEntry)")
map("n", "<C-n>", "<Plug>(YankyNextEntry)")
map("n", "<leader>fy", "<cmd>Telescope yank_history<cr>", { desc = "Yank history" })

map("n", "<leader>cn", function()
	require("neogen").generate()
end, { desc = "Doc comment" })
map("n", "<leader>u", "<cmd>UndotreeToggle<cr>", { desc = "Undo tree" })
map("n", "<leader>z", function()
	Snacks.zen()
end, { desc = "Zen mode" })

require("persistence").setup({})
map("n", "<leader>qs", function()
	require("persistence").load()
end, { desc = "Restore session" })
map("n", "<leader>ql", function()
	require("persistence").load({ last = true })
end, { desc = "Last session" })
map("n", "<leader>qd", function()
	require("persistence").stop()
end, { desc = "Don't save session" })
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })
