{pkgs, ...}: {
  programs.fish = {
    enable = true;

    shellAliases = {
      ls = "eza --icons";
      ll = "eza -lah --icons --git";
      tree = "eza --tree --icons";
      cat = "bat";
      grep = "rg";

      # nh knows where the flake is (programs.nh.flake = ~/cfg)
      rebuild = "nh os switch";
      testos = "nh os test";
      buildos = "nh os build";
      update = "nh os switch --update";
      clean = "nh clean all --keep 5";
      cfg = "cd ~/cfg";

      nfmt = "nix fmt";
      ncheck = "nix flake check ~/cfg";
      nlint = "statix check . && deadnix .";
      nwhy = "nix why-depends";
      nshow = "nix flake show";
      ns = "nix search nixpkgs";
      nd = "nix develop";
      nb = "nix build";
      nr = "nix run";

      ff = "fastfetch";

      ports = "ss -tulpn";
      reload = "exec fish";
    };

    interactiveShellInit = ''
      set -g fish_greeting ""
      # `nix shell` / `nix develop` drop you into fish instead of bash.
      ${pkgs.nix-your-shell}/bin/nix-your-shell fish | source
    '';
  };

  programs.starship = {
    enable = true;

    settings = {
      add_newline = true;
      format = "$username$hostname$directory$git_branch$git_status$nix_shell$cmd_duration$line_break$character";

      username = {
        show_always = false;
        style_user = "bold cyan";
        format = "[$user]($style) ";
      };

      hostname = {
        ssh_only = true;
        style = "bold purple";
        format = "[@$hostname]($style) ";
      };

      directory = {
        style = "bold cyan";
        truncation_length = 3;
        truncate_to_repo = true;
      };

      git_branch = {
        symbol = " ";
        style = "bold purple";
        format = "[$symbol$branch]($style) ";
      };

      git_status = {
        style = "bold red";
        format = "([$all_status$ahead_behind]($style) )";
      };

      nix_shell = {
        symbol = " ";
        style = "bold blue";
        format = "[$symbol$state]($style) ";
      };

      cmd_duration = {
        min_time = 1000;
        format = "[$duration]($style) ";
        style = "dimmed white";
      };

      character = {
        success_symbol = "[❯](bold cyan)";
        error_symbol = "[❯](bold red)";
      };
    };
  };

  programs.zoxide.enable = true;
  programs.fzf.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv = {
      enable = true;
      package = pkgs.lixPackageSets.stable.nix-direnv; # built against Lix
    };
  };

  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      rebase.autoStash = true;
      fetch.prune = true;
      merge.conflictStyle = "zdiff3";
      diff.algorithm = "histogram";
      rerere.enabled = true;
      core.editor = "nvim";
      color.ui = "auto";
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      navigate = true;
      line-numbers = true;
      syntax-theme = "base16";
    };
  };

  programs.bat.enable = true;
  programs.eza.enable = true;

  # ripgrep/fd/jq/btop/... come from modules/system/development.nix,
  # fzf/zoxide/bat/eza/delta/fastfetch from their programs.* modules.
  home.packages = with pkgs; [
    duf
    dust
    procs
    bottom
    hyperfine
    tokei
  ];
}
