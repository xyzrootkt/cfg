{username, ...}: {
  imports = [
    ./shell.nix
    ./development.nix
    ./nvim.nix
    ./desktop.nix
    ./niri.nix
    ./noctalia.nix
    ./appearance.nix
    ./rice.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";

  # Standard XDG folders + the ones the desktop expects.
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  home.sessionVariables = {
    XDG_CACHE_HOME = "$HOME/.cache";
    XDG_CONFIG_HOME = "$HOME/.config";
  };

  systemd.user.tmpfiles.rules = [
    "d %h/Pictures/Wallpapers - - - -"
    "d %h/Pictures/Screenshots - - - -"
    "d %h/.cache - - - -"
  ];

  # Keep the value from your existing Home Manager configuration.
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
