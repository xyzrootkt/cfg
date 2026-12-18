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

  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      # Browser
      "text/html" = "firefox.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
      "x-scheme-handler/about" = "firefox.desktop";
      "x-scheme-handler/unknown" = "firefox.desktop";

      # Video / audio
      "video/mp4" = "mpv.desktop";
      "video/webm" = "mpv.desktop";
      "video/x-matroska" = "mpv.desktop";
      "video/quicktime" = "mpv.desktop";
      "audio/mpeg" = "mpv.desktop";
      "audio/flac" = "mpv.desktop";
      "audio/ogg" = "mpv.desktop";

      # File manager
      "inode/directory" = "org.kde.dolphin.desktop";

      # Terminal
      "x-scheme-handler/terminal" = "kitty.desktop";
    };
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
