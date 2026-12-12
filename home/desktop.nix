{
  inputs,
  pkgs,
  ...
}: {
  # firefox comes from its NixOS programs.* module;
  # the desktop shell itself is Noctalia (./noctalia.nix).
  home.packages = with pkgs; [
    kitty

    brightnessctl
    playerctl
    pamixer
    pavucontrol
    grim
    slurp
    wl-clipboard

    kdePackages.dolphin
    kdePackages.kio-extras
    kdePackages.ffmpegthumbs
    kdePackages.kdegraphics-thumbnailers
    kdePackages.ark

    networkmanagerapplet
    blueman
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications."inode/directory" = "org.kde.dolphin.desktop";
  };

  home.file = {
    ".local/share/wallpapers/gruvbox" = {
      source = inputs.gruvbox-wallpapers.packages."${pkgs.stdenv.hostPlatform.system}".default;
      recursive = true;
    };
  };
}
