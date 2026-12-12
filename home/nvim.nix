{
  pkgs,
  username,
  ...
}: let
  treesitter = pkgs.vimPlugins.nvim-treesitter.withPlugins (p:
    with p; [
      asm
      bash
      c
      cmake
      cpp
      css
      diff
      dockerfile
      fish
      git_rebase
      gitcommit
      gitignore
      go
      gomod
      html
      javascript
      json
      kdl
      linkerscript
      lua
      luadoc
      make
      markdown
      markdown_inline
      nasm
      nix
      php
      printf
      python
      qmljs
      query
      regex
      ron
      rust
      sql
      toml
      tsx
      typescript
      vim
      vimdoc
      yaml
      zig
    ]);
in {
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;

    withNodeJs = false;
    withPython3 = false;
    withRuby = false;

    extraPackages = with pkgs; [
      ripgrep
      fd
      lazygit
      wl-clipboard
      lldb # lldb-dap for nvim-dap

      nixd
      lua-language-server
      clang-tools
      zls
      gopls
      basedpyright
      ruff
      typescript-language-server
      vscode-langservers-extracted
      bash-language-server
      marksman
      taplo
      yaml-language-server
      neocmakelsp
      phpactor
      asm-lsp
      dockerfile-language-server
      kdePackages.qtdeclarative # qmlls

      alejandra
      stylua
      prettierd
      shfmt
      shellcheck
      gofumpt
    ];

    plugins = with pkgs.vimPlugins; [
      # catppuccin-nvim
      nvim-web-devicons
      snacks-nvim
      noice-nvim
      nui-nvim
      lualine-nvim
      dropbar-nvim
      nvim-colorizer-lua
      rainbow-delimiters-nvim
      fidget-nvim
      tiny-inline-diagnostic-nvim
      render-markdown-nvim

      treesitter
      nvim-treesitter-textobjects
      nvim-treesitter-context
      nvim-ts-autotag
      nvim-ufo
      promise-async

      nvim-lspconfig
      blink-cmp
      friendly-snippets
      lazydev-nvim
      inc-rename-nvim
      conform-nvim
      nvim-lint
      trouble-nvim
      aerial-nvim
      crates-nvim
      neogen

      nvim-dap
      nvim-dap-ui
      nvim-dap-virtual-text
      nvim-nio

      plenary-nvim
      telescope-nvim
      telescope-fzf-native-nvim
      telescope-ui-select-nvim
      oil-nvim
      harpoon2
      flash-nvim
      grug-far-nvim
      which-key-nvim

      mini-nvim
      yanky-nvim
      todo-comments-nvim
      persistence-nvim
      nvim-bqf
      undotree
      vim-sleuth

      gitsigns-nvim
      diffview-nvim
      toggleterm-nvim
    ];

    initLua = ''
      vim.g.mapleader = " "
      vim.g.maplocalleader = " "

      local o = vim.opt
      o.number = true
      o.relativenumber = true
      o.signcolumn = "yes"
      o.cursorline = true
      o.scrolloff = 8
      o.sidescrolloff = 8
      o.wrap = false
      o.splitright = true
      o.splitbelow = true
      o.ignorecase = true
      o.smartcase = true
      o.inccommand = "split"
      o.undofile = true
      o.swapfile = false
      o.updatetime = 250
      o.timeoutlen = 400
      o.clipboard = "unnamedplus"
      o.mouse = "a"
      o.termguicolors = true
      o.showmode = false
      o.laststatus = 3
      o.expandtab = true
      o.shiftwidth = 4
      o.tabstop = 4
      o.smartindent = true
      o.list = true
      o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
      o.fillchars = { eob = " ", fold = " ", foldopen = "-", foldclose = "+", foldsep = " " }
      o.winborder = "rounded"
      o.pumheight = 12
      o.confirm = true
      o.foldcolumn = "0"
      o.foldlevel = 99
      o.foldlevelstart = 99
      o.foldenable = true
      o.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "folds" }

      local map = vim.keymap.set

      local function noctalia_palette()
        local data_home = vim.env.XDG_DATA_HOME or (vim.env.HOME .. "/.local/share")
        local ok, p = pcall(dofile, data_home .. "/noctalia/nvim.lua")
        if ok and type(p) == "table" then return p end
        return {
          bg = "#1a1a1a", bg_alt = "#202020", bg_hi = "#2a2a2a",
          fg = "#e0e0e0", fg_dim = "#a0a0a0", muted = "#707070", border = "#404040",
          accent = "#8ab4f8", on_accent = "#101010", secondary = "#c59ef0",
          tertiary = "#f0c674", error = "#ef6b73", selection = "#3a3a3a",
        }
      end

      local function apply_noctalia()
        local p = noctalia_palette()
        local hl = vim.api.nvim_set_hl

        vim.cmd("highlight clear")
        vim.g.colors_name = "noctalia"
        vim.o.background = "dark"

        hl(0, "Normal", { fg = p.fg, bg = p.bg })
        hl(0, "NormalFloat", { fg = p.fg, bg = p.bg_alt })
        hl(0, "FloatBorder", { fg = p.border, bg = p.bg_alt })
        hl(0, "CursorLine", { bg = p.bg_alt })
        hl(0, "CursorLineNr", { fg = p.accent, bold = true })
        hl(0, "LineNr", { fg = p.muted })
        hl(0, "SignColumn", { bg = p.bg })
        hl(0, "Visual", { bg = p.selection })
        hl(0, "Search", { fg = p.on_accent, bg = p.tertiary })
        hl(0, "IncSearch", { fg = p.on_accent, bg = p.accent })
        hl(0, "MatchParen", { fg = p.accent, bold = true, underline = true })
        hl(0, "Pmenu", { fg = p.fg, bg = p.bg_hi })
        hl(0, "PmenuSel", { fg = p.on_accent, bg = p.accent })
        hl(0, "StatusLine", { fg = p.fg, bg = p.bg_alt })
        hl(0, "Folded", { fg = p.fg_dim, bg = p.bg_alt })
        hl(0, "NonText", { fg = p.border })
        hl(0, "Whitespace", { fg = p.border })
        hl(0, "Directory", { fg = p.accent })
        hl(0, "Title", { fg = p.accent, bold = true })
        hl(0, "Todo", { fg = p.bg, bg = p.tertiary, bold = true })

        hl(0, "Comment", { fg = p.muted, italic = true })
        hl(0, "Constant", { fg = p.secondary })
        hl(0, "String", { fg = p.tertiary })
        hl(0, "Number", { fg = p.secondary })
        hl(0, "Identifier", { fg = p.fg })
        hl(0, "Function", { fg = p.accent })
        hl(0, "Statement", { fg = p.accent })
        hl(0, "Keyword", { fg = p.accent })
        hl(0, "Operator", { fg = p.fg_dim })
        hl(0, "PreProc", { fg = p.secondary })
        hl(0, "Type", { fg = p.secondary })
        hl(0, "Special", { fg = p.tertiary })
        hl(0, "Error", { fg = p.error })
        hl(0, "ErrorMsg", { fg = p.error, bold = true })
        hl(0, "WarningMsg", { fg = p.tertiary })

        hl(0, "DiagnosticError", { fg = p.error })
        hl(0, "DiagnosticWarn", { fg = p.tertiary })
        hl(0, "DiagnosticInfo", { fg = p.accent })
        hl(0, "DiagnosticHint", { fg = p.secondary })
        hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = p.error })
        hl(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = p.tertiary })
        hl(0, "DiagnosticUnderlineInfo", { undercurl = true, sp = p.accent })
        hl(0, "DiagnosticUnderlineHint", { undercurl = true, sp = p.secondary })

        local ansi = {
          p.bg_hi, p.error, p.secondary, p.tertiary,
          p.accent, p.secondary, p.accent, p.fg_dim,
          p.muted, p.error, p.secondary, p.tertiary,
          p.accent, p.secondary, p.accent, p.fg,
        }
        for i, c in ipairs(ansi) do vim.g["terminal_color_" .. (i - 1)] = c end
      end

      apply_noctalia()
      vim.api.nvim_create_autocmd("FocusGained", { callback = apply_noctalia })
      vim.api.nvim_create_user_command("NoctaliaReload", apply_noctalia, {})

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
      ███╗   ██╗██╗██╗  ██╗██╗   ██╗██╗███╗   ███╗
      ████╗  ██║██║╚██╗██╔╝██║   ██║██║████╗ ████║
      ██╔██╗ ██║██║ ╚███╔╝ ██║   ██║██║██╔████╔██║
      ██║╚██╗██║██║ ██╔██╗ ╚██╗ ██╔╝██║██║╚██╔╝██║
      ██║ ╚████║██║██╔╝ ██╗ ╚████╔╝ ██║██║ ╚═╝ ██║
      ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝  ╚═══╝  ╚═╝╚═╝     ╚═╝]],
            keys = {
              { icon = " ", key = "f", desc = "Find file", action = ":Telescope find_files" },
              { icon = " ", key = "g", desc = "Grep", action = ":Telescope live_grep" },
              { icon = " ", key = "r", desc = "Recent", action = ":Telescope oldfiles" },
              { icon = " ", key = "n", desc = "New file", action = ":ene | startinsert" },
              { icon = " ", key = "s", desc = "Restore session", action = function() require("persistence").load() end },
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

      require("noice").setup({
        lsp = {
          override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
            ["vim.lsp.util.stylize_markdown"] = true,
          },
          signature = { enabled = false },
        },
        presets = {
          bottom_search = true,
          command_palette = true,
          long_message_to_split = true,
          inc_rename = true,
          lsp_doc_border = true,
        },
      })

      require("lualine").setup({
        options = {
          globalstatus = true,
          component_separators = "",
          section_separators = { left = "", right = "" },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff", "diagnostics" },
          lualine_c = { { "filename", path = 1 } },
          lualine_x = {
            function()
              local names = {}
              for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do table.insert(names, c.name) end
              return #names > 0 and (" " .. table.concat(names, ",")) or ""
            end,
            "filetype",
          },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      })

      require("dropbar").setup({})
      require("colorizer").setup()
      require("fidget").setup({})
      require("render-markdown").setup({})

      require("tiny-inline-diagnostic").setup({ preset = "modern", transparent_bg = true })

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(ev)
          if pcall(vim.treesitter.start, ev.buf) then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })

      require("nvim-treesitter-textobjects").setup({
        select = { lookahead = true },
        move = { set_jumps = true },
      })
      local sel = require("nvim-treesitter-textobjects.select")
      local mv = require("nvim-treesitter-textobjects.move")
      for key, cap in pairs({
        af = "@function.outer", ["if"] = "@function.inner",
        ac = "@class.outer",    ic = "@class.inner",
        al = "@loop.outer",     il = "@loop.inner",
      }) do
        map({ "x", "o" }, key, function() sel.select_textobject(cap, "textobjects") end)
      end
      map({ "n", "x", "o" }, "]f", function() mv.goto_next_start("@function.outer", "textobjects") end, { desc = "Next function" })
      map({ "n", "x", "o" }, "[f", function() mv.goto_previous_start("@function.outer", "textobjects") end, { desc = "Prev function" })
      map({ "n", "x", "o" }, "]c", function() mv.goto_next_start("@class.outer", "textobjects") end, { desc = "Next class" })
      map({ "n", "x", "o" }, "[c", function() mv.goto_previous_start("@class.outer", "textobjects") end, { desc = "Prev class" })

      require("treesitter-context").setup({ max_lines = 3 })
      require("nvim-ts-autotag").setup()

      require("ufo").setup({
        provider_selector = function() return { "treesitter", "indent" } end,
      })
      map("n", "zR", require("ufo").openAllFolds, { desc = "Open all folds" })
      map("n", "zM", require("ufo").closeAllFolds, { desc = "Close all folds" })
      map("n", "zp", require("ufo").peekFoldedLinesUnderCursor, { desc = "Peek fold" })

      require("blink.cmp").setup({
        keymap = {
          preset = "enter",
          ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
          ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
          ["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
        },
        appearance = { nerd_font_variant = "mono" },
        completion = {
          list = { selection = { preselect = true, auto_insert = false } },
          documentation = { auto_show = true, auto_show_delay_ms = 200 },
          ghost_text = { enabled = true },
          menu = { draw = { treesitter = { "lsp" } } },
        },
        signature = { enabled = true },
        sources = {
          default = { "lazydev", "lsp", "path", "snippets", "buffer" },
          providers = {
            lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
          },
        },
        fuzzy = { implementation = "prefer_rust_with_warning" },
      })

      require("lazydev").setup({})

      vim.diagnostic.config({
        severity_sort = true,
        underline = true,
        update_in_insert = false,
        virtual_text = false,
        float = { border = "rounded", source = "if_many" },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = "󰅚 ",
            [vim.diagnostic.severity.WARN] = "󰀪 ",
            [vim.diagnostic.severity.INFO] = "󰋽 ",
            [vim.diagnostic.severity.HINT] = "󰌶 ",
          },
        },
      })

      local caps = require("blink.cmp").get_lsp_capabilities()
      caps.textDocument.foldingRange = { dynamicRegistration = false, lineFoldingOnly = true }
      vim.lsp.config("*", { capabilities = caps })

      local flake = "/home/${username}/cfg"
      vim.lsp.config("nixd", {
        settings = {
          nixd = {
            nixpkgs = { expr = 'import (builtins.getFlake "' .. flake .. '").inputs.nixpkgs { }' },
            formatting = { command = { "alejandra" } },
            options = {
              nixos = { expr = '(builtins.getFlake "' .. flake .. '").nixosConfigurations.nixos.options' },
              home_manager = {
                expr = '(builtins.getFlake "' .. flake .. '").nixosConfigurations.nixos.options.home-manager.users.type.getSubOptions [ ]',
              },
            },
          },
        },
      })

      vim.lsp.config("clangd", {
        cmd = { "clangd", "--background-index", "--clang-tidy", "--completion-style=detailed", "--header-insertion=never" },
      })

      vim.lsp.config("rust_analyzer", {
        cmd = { "${pkgs.rust-analyzer}/bin/rust-analyzer" },
        settings = {
          ["rust-analyzer"] = {
            check = { command = "clippy" },
            cargo = { allFeatures = true },
          },
        },
      })

      vim.lsp.config("asm_lsp", { filetypes = { "asm", "nasm", "vmasm" } })

      vim.lsp.enable({
        "nixd", "lua_ls", "clangd", "rust_analyzer", "zls", "gopls",
        "basedpyright", "ruff", "ts_ls", "html", "cssls", "jsonls",
        "bashls", "marksman", "taplo", "yamlls", "neocmake", "phpactor",
        "asm_lsp", "dockerls", "qmlls",
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local tb = require("telescope.builtin")
          local bmap = function(keys, fn, desc)
            map("n", keys, fn, { buffer = ev.buf, desc = desc })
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

          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if client and client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
          end
        end,
      })

      require("inc_rename").setup({})
      map("n", "<leader>rn", function() return ":IncRename " .. vim.fn.expand("<cword>") end, { expr = true, desc = "Rename" })

      require("trouble").setup({})
      require("crates").setup({})
      require("aerial").setup({ attach_mode = "global", backends = { "lsp", "treesitter", "markdown" } })
      require("neogen").setup({ snippet_engine = "nvim" })

      require("conform").setup({
        formatters_by_ft = {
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
          if vim.g.autoformat == false or vim.b[buf].autoformat == false then return end
          return { timeout_ms = 1500, lsp_format = "fallback" }
        end,
      })
      map({ "n", "v" }, "<leader>cf", function() require("conform").format({ lsp_format = "fallback" }) end, { desc = "Format" })
      map("n", "<leader>tf", function()
        vim.g.autoformat = vim.g.autoformat == false
        vim.notify("Format on save: " .. (vim.g.autoformat == false and "off" or "on"))
      end, { desc = "Toggle format on save" })

      require("lint").linters_by_ft = { sh = { "shellcheck" }, bash = { "shellcheck" } }
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
        callback = function() require("lint").try_lint() end,
      })

      local dap, dapui = require("dap"), require("dapui")
      dap.adapters.lldb = { type = "executable", command = "lldb-dap", name = "lldb" }
      local pick_exe = function()
        return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
      end
      local lldb_cfgs = {
        { name = "Launch", type = "lldb", request = "launch", program = pick_exe, cwd = "''${workspaceFolder}", stopOnEntry = false },
        { name = "Attach QEMU gdbstub :1234", type = "lldb", request = "attach", program = pick_exe, attachCommands = { "gdb-remote localhost:1234" } },
      }
      for _, ft in ipairs({ "c", "cpp", "rust", "zig" }) do dap.configurations[ft] = lldb_cfgs end

      dapui.setup()
      require("nvim-dap-virtual-text").setup({})
      dap.listeners.after.event_initialized.dapui = function() dapui.open() end
      dap.listeners.before.event_terminated.dapui = function() dapui.close() end
      dap.listeners.before.event_exited.dapui = function() dapui.close() end
      vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
      vim.fn.sign_define("DapStopped", { text = "", texthl = "DiagnosticWarn", linehl = "Visual" })

      map("n", "<F5>", dap.continue, { desc = "Debug: continue" })
      map("n", "<F10>", dap.step_over, { desc = "Debug: step over" })
      map("n", "<F11>", dap.step_into, { desc = "Debug: step into" })
      map("n", "<F12>", dap.step_out, { desc = "Debug: step out" })
      map("n", "<leader>db", dap.toggle_breakpoint, { desc = "Breakpoint" })
      map("n", "<leader>dB", function() dap.set_breakpoint(vim.fn.input("Condition: ")) end, { desc = "Conditional breakpoint" })
      map("n", "<leader>dr", dap.repl.open, { desc = "REPL" })
      map("n", "<leader>du", dapui.toggle, { desc = "Debug UI" })
      map("n", "<leader>dt", dap.terminate, { desc = "Terminate" })

      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          prompt_prefix = "   ",
          selection_caret = " ",
          sorting_strategy = "ascending",
          layout_config = { prompt_position = "top" },
          file_ignore_patterns = { "%.git/", "node_modules/", "target/", "result/" },
        },
        pickers = { find_files = { hidden = true } },
        extensions = { ["ui-select"] = { require("telescope.themes").get_dropdown() } },
      })
      pcall(telescope.load_extension, "fzf")
      pcall(telescope.load_extension, "ui-select")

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
      map("n", "<leader>fn", function() Snacks.notifier.show_history() end, { desc = "Notifications" })
      map("n", "<leader>/", tb.current_buffer_fuzzy_find, { desc = "Search buffer" })
      map("n", "<leader><leader>", tb.buffers, { desc = "Buffers" })

      require("oil").setup({
        default_file_explorer = true,
        view_options = { show_hidden = true },
        float = { padding = 4 },
      })
      map("n", "-", "<cmd>Oil<cr>", { desc = "Parent directory" })
      map("n", "<leader>e", function() require("oil").toggle_float() end, { desc = "File explorer" })

      local harpoon = require("harpoon")
      harpoon:setup()
      map("n", "<leader>a", function() harpoon:list():add() end, { desc = "Harpoon add" })
      map("n", "<leader>m", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon menu" })
      for i = 1, 5 do
        map("n", "<leader>" .. i, function() harpoon:list():select(i) end, { desc = "Harpoon " .. i })
      end

      require("flash").setup({})
      map({ "n", "x", "o" }, "s", function() require("flash").jump() end, { desc = "Flash" })
      map({ "n", "x", "o" }, "S", function() require("flash").treesitter() end, { desc = "Flash treesitter" })

      require("grug-far").setup({})
      map("n", "<leader>sr", "<cmd>GrugFar<cr>", { desc = "Search & replace" })
      map("n", "<leader>o", "<cmd>AerialToggle<cr>", { desc = "Symbols outline" })
      map("n", "<leader>;", function() require("dropbar.api").pick() end, { desc = "Pick breadcrumb" })

      require("mini.ai").setup()
      require("mini.pairs").setup()
      require("mini.splitjoin").setup()
      require("mini.surround").setup({
        mappings = {
          add = "gsa", delete = "gsd", find = "gsf", find_left = "gsF",
          highlight = "gsh", replace = "gsr", update_n_lines = "gsn",
        },
      })
      require("todo-comments").setup({})

      require("yanky").setup({})
      pcall(telescope.load_extension, "yank_history")
      map({ "n", "x" }, "p", "<Plug>(YankyPutAfter)")
      map({ "n", "x" }, "P", "<Plug>(YankyPutBefore)")
      map("n", "<C-p>", "<Plug>(YankyPreviousEntry)")
      map("n", "<C-n>", "<Plug>(YankyNextEntry)")
      map("n", "<leader>fy", "<cmd>Telescope yank_history<cr>", { desc = "Yank history" })

      map("n", "<leader>cn", function() require("neogen").generate() end, { desc = "Doc comment" })
      map("n", "<leader>u", "<cmd>UndotreeToggle<cr>", { desc = "Undo tree" })
      map("n", "<leader>z", function() Snacks.zen() end, { desc = "Zen mode" })

      require("persistence").setup({})
      map("n", "<leader>qs", function() require("persistence").load() end, { desc = "Restore session" })
      map("n", "<leader>ql", function() require("persistence").load({ last = true }) end, { desc = "Last session" })
      map("n", "<leader>qd", function() require("persistence").stop() end, { desc = "Don't save session" })
      map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })

      require("gitsigns").setup({
        on_attach = function(buf)
          local gs = require("gitsigns")
          local bmap = function(keys, fn, desc) map("n", keys, fn, { buffer = buf, desc = desc }) end
          bmap("]h", function() gs.nav_hunk("next") end, "Next hunk")
          bmap("[h", function() gs.nav_hunk("prev") end, "Prev hunk")
          bmap("<leader>hs", gs.stage_hunk, "Stage hunk")
          bmap("<leader>hr", gs.reset_hunk, "Reset hunk")
          bmap("<leader>hp", gs.preview_hunk, "Preview hunk")
          bmap("<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
        end,
      })
      require("diffview").setup({})
      map("n", "<leader>gg", function() Snacks.lazygit() end, { desc = "LazyGit" })
      map("n", "<leader>gd", "<cmd>DiffviewOpen<cr>", { desc = "Diff view" })
      map("n", "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", { desc = "File history" })
      map("n", "<leader>gc", "<cmd>DiffviewClose<cr>", { desc = "Close diff view" })

      require("toggleterm").setup({
        open_mapping = [[<C-\>]],
        direction = "float",
        float_opts = { border = "rounded" },
      })

      local wk = require("which-key")
      wk.setup({ preset = "helix" })
      wk.add({
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>h", group = "hunk" },
        { "<leader>l", group = "lsp" },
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
      map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Delete buffer" })
      map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
      map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })
      map("v", "<", "<gv")
      map("v", ">", ">gv")
      map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
      map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics" })
      map("n", "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Buffer diagnostics" })
      map("n", "<leader>xt", "<cmd>Trouble todo toggle<cr>", { desc = "TODOs" })
      map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })

      vim.api.nvim_create_autocmd("TextYankPost", {
        callback = function() vim.hl.on_yank({ timeout = 150 }) end,
      })

      vim.api.nvim_create_autocmd("BufReadPost", {
        callback = function(ev)
          local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
          if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
          end
        end,
      })
    '';
  };
}
