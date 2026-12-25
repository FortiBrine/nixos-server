{
  description = "NixOS server IaC";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    netbird-nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable-small";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix.url = "github:ryantm/agenix";
    agenix.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, netbird-nixpkgs, agenix, disko, ... }@inputs: {
    nixosConfigurations = {
      oracle-server1 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/oracle-server1/hardware-configuration.nix
          ./hosts/oracle-server1/configuration.nix
          agenix.nixosModules.default
          disko.nixosModules.disko
        ];
      };

      oracle-ampere = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          ./hosts/oracle-ampere/configuration.nix
          agenix.nixosModules.default
          { services.netbird.package = netbird-nixpkgs.legacyPackages.aarch64-linux.netbird; }
        ];
      };

      mexican-pearl18408 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/mexican-pearl18408/hardware-configuration.nix
          ./hosts/mexican-pearl18408/configuration.nix
          agenix.nixosModules.default
        ];
      };

      envious-violet-caribou = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/envious-violet-caribou/hardware-configuration.nix
          ./hosts/envious-violet-caribou/configuration.nix
          agenix.nixosModules.default
          disko.nixosModules.disko
          { services.netbird.package = netbird-nixpkgs.legacyPackages.x86_64-linux.netbird; }
        ];
      };
    };
  };
}
