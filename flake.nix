{
  description = "NixOS + Home Manager setup for delthea";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    home-manager.url = "github:nix-community/home-manager/release-25.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true; # <-- must be set here
        };
      };

    in
    {
      nixosConfigurations = {
        nix-dev = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./hosts/nix-dev/configuration.nix
            inputs.sops-nix.nixosModules.sops
            home-manager.nixosModules.home-manager
            {
              home-manager.users.delthea = import ./home/deltheavy/home.nix;
              home-manager.extraSpecialArgs = { inherit inputs pkgs; };
            }
          ];
        };
        laptop = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./hosts/laptop/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.users.delthea = import ./home/delight/home.nix;
              home-manager.extraSpecialArgs = { inherit inputs pkgs; };
            }
          ];
        };
        core-server = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            inputs.sops-nix.nixosModules.sops
            ./hosts/core_server/configuration.nix
          ];
        };
      };
    };
}
