{pkgs, ...}: {
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10; # keep /boot from filling up
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 3;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = true;

  time.timeZone = "Europe/Warsaw";
  # UI language: English everywhere.
  # Regional formats: 24h time / dd.mm.yyyy dates (en_GB), A4 paper, metric
  # units, zloty and Polish phone/address formats (pl_PL).
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_TIME = "en_GB.UTF-8";
    LC_PAPER = "pl_PL.UTF-8";
    LC_MEASUREMENT = "pl_PL.UTF-8";
    LC_MONETARY = "pl_PL.UTF-8";
    LC_TELEPHONE = "pl_PL.UTF-8";
    LC_ADDRESS = "pl_PL.UTF-8";
  };

  # Polish keyboard layout on the console and in the Wayland/X11 session.
  console.keyMap = "pl2";
  services.xserver.xkb = {
    layout = "pl";
    variant = "";
  };

  services.printing.enable = true;
  services.libinput.enable = true;

  security.rtkit.enable = true;
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Compressed RAM swap in front of the disk swap partition.
  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };

  # btrfs: transparent zstd compression (new writes) + monthly scrub.
  fileSystems."/".options = ["compress=zstd" "noatime"];
  fileSystems."/home".options = ["compress=zstd" "noatime"];
  fileSystems."/nix".options = ["compress=zstd" "noatime"];
  services.btrfs.autoScrub = {
    enable = true;
    interval = "monthly";
    fileSystems = ["/"];
  };

  # Laptop power / thermals / firmware.
  services.power-profiles-daemon.enable = true; # switchable from the bar
  services.thermald.enable = true;
  services.fwupd.enable = true; # fwupdmgr refresh && fwupdmgr update
  services.fstrim.enable = true;
  hardware.enableRedistributableFirmware = true;
}
