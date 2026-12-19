{
  description = "Mehdi NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    helium.url = "github:schembriaiden/helium-browser-nix-flake";
    zedsecure.url = "github:CluvexStudio/ZedSecure";
    hermes-agent.url = "github:NousResearch/hermes-agent";
    dms.url = "github:duxlabs-dev/dux-shell/stable";
    dms.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        inputs.dms.nixosModules.dank-material-shell
        ({ pkgs, ... }: {
          environment.systemPackages = [
            inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
            inputs.zedsecure.packages.${pkgs.stdenv.hostPlatform.system}.default
            inputs.hermes-agent.packages.${pkgs.stdenv.hostPlatform.system}.desktop
          ];
        })
      ];
    };
  };
}