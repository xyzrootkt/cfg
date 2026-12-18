require("snacks").setup({
	bigfile = { enabled = true },
	quickfile = { enabled = true },
	notifier = { enabled = true, timeout = 3000 },
	input = { enabled = true },
	words = { enabled = true },
	scroll = { enabled = true },
	statuscolumn = { enabled = true },
	indent = { enabled = true, scope = { enabled = true } },
	lazygit = { enabled = true },
	zen = { enabled = true },
	dashboard = {
		enabled = true,
		preset = {
			header = [[
         ▄▄▄  ▄▄   ▄▄  ▄▄▄  ▄▄ ▄▄ ▄▄ ▄▄   ▄▄
        ██▀██ ██ ▄ ██ ██▀██ ██▄██ ██ ██▀▄▀██
        ▀███▀  ▀█▀█▀  ▀███▀  ▀█▀  ██ ██   ██
                               ]],
			keys = {
				{ icon = " ", key = "f", desc = "Find file", action = ":Telescope find_files" },
				{ icon = " ", key = "g", desc = "Grep", action = ":Telescope live_grep" },
				{ icon = " ", key = "r", desc = "Recent", action = ":Telescope oldfiles" },
				{ icon = " ", key = "n", desc = "New file", action = ":ene | startinsert" },
				{
					icon = " ",
					key = "s",
					desc = "Restore session",
					action = function()
						require("persistence").load()
					end,
				},
				{ icon = " ", key = "c", desc = "NixOS config", action = ":cd ~/cfg | Telescope find_files" },
				{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
			},
		},
		sections = {
			{ section = "header" },
			{ section = "keys", gap = 1, padding = 1 },
			{ section = "recent_files", icon = " ", title = "Recent files", indent = 2, padding = 1, limit = 6 },
		},
	},
})
