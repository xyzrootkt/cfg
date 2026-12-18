local map = vim.keymap.set

vim.diagnostic.config({
	severity_sort = true,
	underline = true,
	update_in_insert = false,
	virtual_text = false,
	float = {
		border = "rounded",
		source = "if_many",
	},
	jump = {
		float = true,
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "󰅚 ",
			[vim.diagnostic.severity.WARN] = "󰀪 ",
			[vim.diagnostic.severity.INFO] = "󰋽 ",
			[vim.diagnostic.severity.HINT] = "󰌶 ",
		},
	},
})

local capabilities = require("blink.cmp").get_lsp_capabilities()

capabilities.textDocument.foldingRange = {
	dynamicRegistration = false,
	lineFoldingOnly = true,
}

vim.lsp.config("*", {
	capabilities = capabilities,
})

local flake = vim.env.HOME .. "/cfg"

vim.lsp.config("nixd", {
	settings = {
		nixd = {
			nixpkgs = {
				expr = 'import (builtins.getFlake "' .. flake .. '").inputs.nixpkgs { }',
			},
			formatting = {
				command = { "alejandra" },
			},
			options = {
				nixos = {
					expr = '(builtins.getFlake "' .. flake .. '").nixosConfigurations.nixos.options',
				},
				home_manager = {
					expr = '(builtins.getFlake "'
						.. flake
						.. '").nixosConfigurations.nixos.options.home-manager.users.type.getSubOptions [ ]',
				},
			},
		},
	},
})

vim.lsp.config("clangd", {
	cmd = {
		"clangd",
		"--background-index",
		"--clang-tidy",
		"--completion-style=detailed",
		"--header-insertion=never",
	},
})

vim.lsp.config("rust_analyzer", {
	settings = {
		["rust-analyzer"] = {
			check = {
				command = "clippy",
			},
			cargo = {
				allFeatures = true,
			},
		},
	},
})

vim.lsp.config("asm_lsp", {
	filetypes = { "asm", "nasm", "vmasm" },
})

vim.lsp.config("gleam", {
	cmd = { "gleam", "lsp" },
	filetypes = { "gleam" },
	root_markers = {
		"gleam.toml",
		"manifest.toml",
		".git",
	},
})

vim.lsp.enable({
	"nixd",
	"gleam",
	"lua_ls",
	"clangd",
	"rust_analyzer",
	"zls",
	"gopls",
	"basedpyright",
	"ruff",
	"ts_ls",
	"html",
	"cssls",
	"jsonls",
	"bashls",
	"marksman",
	"taplo",
	"yamlls",
	"neocmake",
	"phpactor",
	"asm_lsp",
	"dockerls",
	"qmlls",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "gleam",
	callback = function(ev)
		map("n", "<leader>f", function()
			vim.lsp.buf.format({
				async = true,
				bufnr = ev.buf,
			})
		end, {
			buffer = ev.buf,
			desc = "Format Gleam",
		})
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local tb = require("telescope.builtin")

		local function bmap(keys, fn, desc)
			map("n", keys, fn, {
				buffer = ev.buf,
				desc = desc,
			})
		end

		bmap("gd", tb.lsp_definitions, "Goto definition")
		bmap("gr", tb.lsp_references, "References")
		bmap("gI", tb.lsp_implementations, "Goto implementation")
		bmap("gy", tb.lsp_type_definitions, "Type definition")
		bmap("gD", vim.lsp.buf.declaration, "Goto declaration")
		bmap("<leader>ca", vim.lsp.buf.code_action, "Code action")
		bmap("<leader>ls", tb.lsp_document_symbols, "Document symbols")
		bmap("<leader>lS", tb.lsp_dynamic_workspace_symbols, "Workspace symbols")

		bmap("<leader>th", function()
			vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
		end, "Toggle inlay hints")

		bmap("<leader>lr", "<cmd>LspRestart<cr>", "Restart LSP")
		bmap("<leader>li", "<cmd>checkhealth vim.lsp<cr>", "LSP health")

		local client = vim.lsp.get_client_by_id(ev.data.client_id)

		if client and client.name == "ruff" then
			client.server_capabilities.hoverProvider = false
		end

		if client and client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true, {
				bufnr = ev.buf,
			})
		end
	end,
})
