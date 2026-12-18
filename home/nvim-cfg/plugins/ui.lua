require("lualine").setup({
	options = {
		globalstatus = true,
		component_separators = "",
		section_separators = { left = "", right = "" },
		disabled_filetypes = { statusline = { "snacks_dashboard" } },
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch", "diff", "diagnostics" },
		lualine_c = { { "filename", path = 1 } },
		lualine_x = {
			function()
				local names = {}
				for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
					table.insert(names, c.name)
				end
				return #names > 0 and (" " .. table.concat(names, ",")) or ""
			end,
			"filetype",
		},
		lualine_y = { "progress" },
		lualine_z = { "location" },
	},
})

require("noice").setup({
	lsp = {
		override = {
			["vim.lsp.util.convert_input_to_markdown_lines"] = true,
			["vim.lsp.util.stylize_markdown"] = true,
		},
		progress = { enabled = false }, -- fidget already shows LSP progress
		signature = { enabled = false }, -- blink.cmp handles signature help
	},
	routes = {
		{ filter = { event = "msg_show", kind = "", find = "written" }, opts = { skip = true } },
	},
	presets = {
		bottom_search = true,
		command_palette = true,
		long_message_to_split = true,
		inc_rename = true,
		lsp_doc_border = true,
	},
})

require("dropbar").setup({})
require("colorizer").setup()
require("fidget").setup({})
require("render-markdown").setup({})
require("tiny-inline-diagnostic").setup({ preset = "modern", transparent_bg = true })
require("treesitter-context").setup({ max_lines = 3 })
