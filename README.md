<img src="./assets/nixos.svg" align="left" width="120" />

# rootkt's NixOS Configuration

My personal NixOS setup, managed with Nix Flakes, Home Manager and nh. Uses Lix as the Nix implementation.

<br clear="left" />

## Desktop

- Niri
- Noctalia Shell
- Kitty
- Neovim
- Firefox
- MPV

## Features

- Home Manager
- NVIDIA and Intel graphics configuration
- Dynamic theming with Noctalia
- Wallpaper-based color generation
- Custom GTK and Qt themes
- Pywalfox integration
- Stylus themes for websites
- Custom Noctalia templates and plugins
- Declarative system and user configuration

## Local web stack

Apache, PHP, MariaDB and phpMyAdmin, started on demand:

```bash
xampp start   # also: stop, restart, status, logs
```

- Site: http://localhost (files in `/srv/http`)
- phpMyAdmin: http://localhost/phpmyadmin (user `dev`, password `dev`, local only)

## Hardware

- MSI Thin 15 B12UC
- Intel Core i5-12450H
- NVIDIA GeForce RTX 3050 Laptop GPU (4 GB)
- Intel integrated graphics
- Intel AX211 Wi-Fi

## Installation

Clone the repository:

```bash
git clone https://github.com/xyzrootkt/cfg.git
cd cfg
```

Apply the configuration:

```bash
nh os switch . -- --flake .#nixos
```

## Updating

Update flake inputs:

```bash
nix flake update
```

Apply the changes:

```bash
nh os switch . -- --flake .#nixos
```

## Other Commands

```bash
nh os build . -- --flake .#nixos
nh os test . -- --flake .#nixos
nix flake check
```

## License

MIT
