{
  config,
  pkgs,
  ...
}: let
  qtct = name: {
    Appearance = {
      style = "Fusion";
      color_scheme_path = "${config.xdg.configHome}/${name}/colors/noctalia.conf";
      custom_palette = true;
      icon_theme = "Papirus-Dark";
      standard_dialogs = "default";
    };
    Fonts = {
      general = ''"JetBrainsMono Nerd Font,10"'';
      fixed = ''"JetBrainsMono Nerd Font,10"'';
    };
  };
in {
  gtk = {
    enable = true;

    # adw-gtk3 follows the libadwaita named colors, which Noctalia's
    # generated noctalia.css overrides (gnome-themes-extra ignores them).
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };

    gtk3.extraCss = ''@import url("noctalia.css");'';
    gtk4.extraCss = ''@import url("noctalia.css");'';

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    cursorTheme = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 24;
    };

    font = {
      name = "JetBrainsMono Nerd Font";
      size = 10;
    };
  };

  # libadwaita / GTK4 apps follow this instead of the GTK theme.
  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    cursor-theme = "Bibata-Modern-Ice";
    icon-theme = "Papirus-Dark";
  };

  # Qt apps (Dolphin, tray menus, qbittorrent, ...) use qt5ct/qt6ct with the
  # palette Noctalia renders into qt*ct/colors/noctalia.conf.
  qt = {
    enable = true;
    platformTheme.name = "qtct";
    qt5ctSettings = qtct "qt5ct";
    qt6ctSettings = qtct "qt6ct";
  };

  home.pointerCursor = {
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    enable = true;
  };

  programs.kitty = {
    enable = true;

    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11.5;
    };

    settings = {
      window_padding_width = 14;
      enable_audio_bell = false;
      scrollback_lines = 10000;
      update_check_interval = 0;
    };

    extraConfig = "globinclude noctalia.conf";
  };
}
