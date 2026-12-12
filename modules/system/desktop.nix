{pkgs, ...}: {
  # niri replaces the previous GNOME/GDM session.
  services.xserver.enable = false;
  services.displayManager.gdm.enable = false;
  services.desktopManager.gnome.enable = false;

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --asterisks --cmd niri-session";
      user = "greeter";
    };
  };

  # Scrollable-tiling compositor. X11 apps run through xwayland-satellite,
  # which niri starts on demand when it is in PATH.
  programs.niri.enable = true;

  # Secrets (VS Code, browsers, git credential helpers) unlocked at login.
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  programs.fish.enable = true;
  programs.dconf.enable = true;
  programs.firefox.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
    ];
  };

  services.dbus.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.upower.enable = true;
  services.blueman.enable = true;
  services.accounts-daemon.enable = true; # user avatar/name in Noctalia

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    XDG_MENU_PREFIX = "plasma-";
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    font-awesome
  ];

  # Desktop apps/tools live in home/desktop.nix; only session-level bits here.
  environment.systemPackages = with pkgs; [
    tuigreet
    xwayland-satellite
    gnome-software
    dconf-editor
    kdePackages.plasma-workspace
    papirus-icon-theme
    bibata-cursors
  ];
}
