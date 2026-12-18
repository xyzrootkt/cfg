local map = vim.keymap.set
local tb = require("telescope.builtin")

map("n", "<leader>ff", tb.find_files, { desc = "Find files" })
map("n", "<leader>fg", tb.live_grep, { desc = "Live grep" })
map("n", "<leader>fw", tb.grep_string, { desc = "Grep word" })
map("n", "<leader>fb", tb.buffers, { desc = "Buffers" })
map("n", "<leader>fr", tb.oldfiles, { desc = "Recent files" })
map("n", "<leader>fh", tb.help_tags, { desc = "Help" })
map("n", "<leader>fk", tb.keymaps, { desc = "Keymaps" })
map("n", "<leader>fd", tb.diagnostics, { desc = "Diagnostics" })
map("n", "<leader>ft", "<cmd>TodoTelescope<cr>", { desc = "TODOs" })
map("n", "<leader>fn", function()
	Snacks.notifier.show_history()
end, { desc = "Notifications" })
map("n", "<leader>/", tb.current_buffer_fuzzy_find, { desc = "Search buffer" })
map("n", "<leader><leader>", tb.buffers, { desc = "Buffers" })

local wk = require("which-key")
wk.setup({ preset = "helix" })
wk.add({
	{ "<leader>f", group = "find" },
	{ "<leader>g", group = "git" },
	{ "<leader>h", group = "hunk" },
	{ "<leader>l", group = "lsp" },
	{ "<leader>b", group = "buffer" },
	{ "<leader>c", group = "code" },
	{ "<leader>d", group = "debug" },
	{ "<leader>q", group = "session" },
	{ "<leader>s", group = "search" },
	{ "<leader>t", group = "toggle" },
	{ "<leader>x", group = "trouble" },
	{ "gs", group = "surround" },
})

map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<leader>bd", function()
	Snacks.bufdelete()
end, { desc = "Delete buffer" })
map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })
map("v", "<", "<gv")
map("v", ">", ">gv")
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
map("n", "<leader>-", "<cmd>split<cr>", { desc = "Split below" })
map("n", "<leader>|", "<cmd>vsplit<cr>", { desc = "Split right" })
map("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move line up" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Leave terminal mode" })
map("n", "<leader>?", function()
	require("which-key").show({ global = false })
end, { desc = "Buffer keymaps" })
map("n", "<leader>xl", "<cmd>Trouble loclist toggle<cr>", { desc = "Location list" })
map("n", "<leader>xq", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix list" })
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics" })
map("n", "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Buffer diagnostics" })
map("n", "<leader>xt", "<cmd>Trouble todo toggle<cr>", { desc = "TODOs" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
