{
  inputs,
  username,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ./modules/system
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup";
    extraSpecialArgs = {inherit inputs username;};
    users.${username} = import ./home;
  };

  security.polkit.enable = true;

  # Keep the value from your existing installation.
  system.stateVersion = "26.05";
}
