{pkgs, ...}: {
  # Compilers/toolchains are system-wide (modules/system/development.nix).
  home.packages = with pkgs; [
    sqlite
    sqlitebrowser
  ];

  programs.git = {
    enable = true;

    settings = {
      user.email = "me@rootkt.dev";
      user.name = "rootkt";
    };
  };

  # Neovim lives in ./nvim.nix
}
