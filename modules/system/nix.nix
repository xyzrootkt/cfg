{
  options,
  pkgs,
  username,
  ...
}: {
  # Lix instead of CppNix (drop-in: same CLI, flakes, nix.conf).
  # nix-direnv is switched to the Lix build in home/shell.nix.
  nix = {
    package = pkgs.lixPackageSets.stable.lix;

    # Flakes only: no channels, NIX_PATH/registry point at this flake's nixpkgs.
    channel.enable = false;

    settings = {
      experimental-features = ["nix-command" "flakes"];
      trusted-users = ["root" "@wheel"];

      max-jobs = "auto";
      cores = 0;
      builders-use-substitutes = true;
      fallback = true; # build locally if a cache is down
      connect-timeout = 5;
      log-lines = 25;
      warn-dirty = false;

      # Keep build deps of live outputs (nice for direnv / nix develop).
      keep-outputs = true;
      keep-derivations = true;

      extra-substituters = ["https://nix-community.cachix.org"];
      extra-trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
    };

    # Dedupe the store on a timer instead of slowing every build.
    optimise.automatic = true;

    # Builds don't make the desktop stutter.
    daemonCPUSchedPolicy = "idle";
    daemonIOSchedClass = "idle";
  };

  nixpkgs.config.allowUnfree = true;

  # nh: nicer rebuilds (diff + nix-output-monitor) and GC.
  #   nh os switch / nh os test / nh os switch --update / nh clean all
  programs.nh = {
    enable = true;
    flake = "/home/${username}/cfg";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 7d --keep 5";
    };
  };

  # `, cowsay hi` and "command not found" suggestions from a prebuilt index.
  programs.nix-index-database.comma.enable = true;

  # Run unpatched binaries (rustup toolchains, VS Code extensions, npm/pip
  # wheels with native code, random downloads) without patchelf.
  programs.nix-ld = {
    enable = true;
    libraries =
      options.programs.nix-ld.libraries.default
      ++ (with pkgs; [
        stdenv.cc.cc.lib
        glib
        nss
        nspr
        icu
        expat
        fontconfig
        freetype
        dbus
        libGL
        libdrm
        mesa
        vulkan-loader
        wayland
        libxkbcommon
        alsa-lib
        libpulseaudio
        libusb1
        libuuid
        gtk3
      ]);
  };

  # Double-click / ./run AppImages directly.
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # fish turns on man-cache generation, which makes every rebuild slow.
  documentation.man.cache.enable = false;

  environment.systemPackages = with pkgs; [
    nix-output-monitor
    nvd
    nix-tree
    nix-diff
    nix-inspect
    nixd
    alejandra
    statix
    deadnix
    cachix
  ];
}
