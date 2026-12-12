{
  pkgs,
  username,
  ...
}: {
  users.users.${username} = {
    isNormalUser = true;
    description = "rootkt";
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
      "video"
      "input"
      "dialout"
    ];
    shell = pkgs.fish;
  };
}
