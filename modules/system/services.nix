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

  services.ollama.enable = true;
  services.tailscale.enable = true;
}
