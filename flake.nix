{
  description = "NixOS laptop configuration with niri, Noctalia and Home Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Desktop shell (bar, launcher, notifications, lock screen, ...).
    # Built against this flake's nixpkgs.
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };

    gruvbox-wallpapers.url = "github:AngelJumbo/gruvbox-wallpapers";

    # Prebuilt nix-index database (weekly) + `,` (comma) wrapper.
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    nixpkgs,
    home-manager,
    nix-index-database,
    ...
  }: let
    system = "x86_64-linux";
    username = "me"; # single place to change the account name
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs username;};
      modules = [
        home-manager.nixosModules.home-manager
        nix-index-database.nixosModules.nix-index
        ./configuration.nix
      ];
    };

    # `nix fmt`
    formatter.${system} = pkgs.alejandra;

    # `nix develop` inside ~/cfg: tooling for editing this config.
    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [nixd alejandra statix deadnix nvd];
    };
  };
}
