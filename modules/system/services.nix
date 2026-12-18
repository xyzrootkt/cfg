{...}: {
  services.flatpak.enable = true;

  services.openssh = {
    enable = true;
    settings.PermitRootLogin = "no";
  };

  networking.firewall.allowedTCPPorts = [
    22
    80
    443
  ];

  services.tailscale.enable = true;
}
