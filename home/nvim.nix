{
  config,
  pkgs,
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
      gleam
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

    plugins = with pkgs.vimPlugins; [
      treesitter
      nvim-lspconfig
      blink-cmp
      friendly-snippets
      nvim-web-devicons
      neogen
      snacks-nvim
      noice-nvim
      lualine-nvim
      gitsigns-nvim
      telescope-nvim
      telescope-fzf-native-nvim
      telescope-ui-select-nvim
      dropbar-nvim
      fidget-nvim
      oil-nvim
      cord-nvim
      lazydev-nvim
      crates-nvim
      diffview-nvim
      aerial-nvim
      which-key-nvim
      conform-nvim
      nvim-lint
      inc-rename-nvim
      trouble-nvim
      toggleterm-nvim
      render-markdown-nvim
      tiny-inline-diagnostic-nvim
      nvim-treesitter-textobjects
      nvim-ts-autotag
      nvim-dap
      nvim-dap-ui
      nvim-ufo
      nvim-dap-virtual-text
      nvim-treesitter-context
      nvim-colorizer-lua
      promise-async
      harpoon2
      flash-nvim
      grug-far-nvim
      mini-nvim
      todo-comments-nvim
      yanky-nvim
      undotree
      persistence-nvim
    ];

    # On neovim's PATH only: LSP servers, formatters and tools used by plugins.
    extraPackages = with pkgs; [
      # language servers
      nixd
      lua-language-server
      clang-tools # clangd + clang-format
      rust-analyzer
      zls
      gopls
      basedpyright
      ruff
      typescript-language-server
      vscode-langservers-extracted # html, cssls, jsonls
      bash-language-server
      marksman
      taplo
      yaml-language-server
      neocmakelsp
      phpactor
      asm-lsp
      dockerfile-language-server
      kdePackages.qtdeclarative # qmlls

      # formatters / linters
      alejandra
      stylua
      gofumpt
      prettierd
      shfmt
      shellcheck

      # used by plugins
      lazygit
      ripgrep
      fd
    ];

    initLua = "require 'init'";
  };

  # Live-editable: lua changes apply on next nvim start without `nh os switch`.
  # Needs the repo at ~/cfg. For a fully pure config use `source = ./nvim-cfg;` instead.
  xdg.configFile."nvim/lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/cfg/home/nvim-cfg";
}
