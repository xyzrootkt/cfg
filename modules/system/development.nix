{pkgs, ...}: {
  programs.git.enable = true;
  programs.zsh.enable = true;
  virtualisation.docker = {
    enable = true;
    enableOnBoot = false; # started on first use (socket activation), faster boot
  };

  environment.systemPackages = with pkgs; [
    vscode

    gcc
    clang
    lld
    gnumake
    cmake
    ninja
    pkg-config

    rustup
    zig
    go
    nodejs
    bun

    gdb
    lldb
    valgrind
    strace

    nasm
    qemu
    grub2
    xorriso
    mtools
    dosfstools

    gleam
    beamPackages.erlang
    rebar3

    gh
    forgejo-cli
    git-lfs

    docker-compose

    curl
    wget
    openssh
    nmap
    inetutils

    unzip
    zip
    p7zip

    btop
    fastfetch
    htop
    pciutils
    usbutils
    lm_sensors
    smartmontools

    tmux
    fzf
    ripgrep
    fd
    lsd
    yazi
    bat
    jq
    file
    tree

    php
    phpPackages.composer
    mariadb

    python3

    platformio
    cisco-packet-tracer_9

    antigravity
  ];

  services.udev.packages = [pkgs.platformio-core.udev];
}
