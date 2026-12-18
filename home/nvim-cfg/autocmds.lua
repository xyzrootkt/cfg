local group = vim.api.nvim_create_augroup("user_autocmds", { clear = true })
local function au(event, opts)
	opts.group = group
	vim.api.nvim_create_autocmd(event, opts)
end

au("TextYankPost", {
	callback = function()
		vim.hl.on_yank({ timeout = 150 })
	end,
})

-- Jump to the last cursor position (not in commit messages).
au("BufReadPost", {
	callback = function(ev)
		if vim.tbl_contains({ "gitcommit", "gitrebase" }, vim.bo[ev.buf].filetype) then
			return
		end
		local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
		if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

au("VimResized", {
	callback = function()
		vim.cmd("tabdo wincmd =")
	end,
})

-- Pick up changes made outside of nvim (git, formatters, other editors).
au({ "FocusGained", "TermClose", "TermLeave" }, {
	callback = function()
		if vim.fn.mode() ~= "c" then
			vim.cmd("checktime")
		end
	end,
})

au("FileType", {
	pattern = { "help", "qf", "man", "checkhealth", "startuptime", "query" },
	callback = function(ev)
		vim.bo[ev.buf].buflisted = false
		vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true, desc = "Close" })
	end,
})

-- Create missing parent directories on save (skips URLs such as oil://).
au("BufWritePre", {
	callback = function(ev)
		if ev.match:match("^%w%w+:[\\/][\\/]") then
			return
		end
		local file = vim.uv.fs_realpath(ev.match) or ev.match
		vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
	end,
})

au("TermOpen", {
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		vim.opt_local.signcolumn = "no"
	end,
})

au("FileType", {
	pattern = { "markdown", "text", "gitcommit" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
	end,
})

-- Per-filetype indentation (formatters enforce the same on save).
local indent = {
	nix = 2,
	yaml = 2,
	json = 2,
	jsonc = 2,
	html = 2,
	css = 2,
	javascript = 2,
	typescript = 2,
	typescriptreact = 2,
	markdown = 2,
}
local tabs = { lua = true, go = true }
au("FileType", {
	pattern = vim.list_extend(vim.tbl_keys(indent), vim.tbl_keys(tabs)),
	callback = function(ev)
		local ft = vim.bo[ev.buf].filetype
		if tabs[ft] then
			vim.bo[ev.buf].expandtab = false
		else
			vim.bo[ev.buf].shiftwidth = indent[ft]
			vim.bo[ev.buf].tabstop = indent[ft]
		end
	end,
})
