{
    description = "NixOS config.";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
        nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

        home-manager = {
            url = "github:nix-community/home-manager/release-26.05";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        nvf = {
            url = "github:notashelf/nvf";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        # sable = {
        #     url = "git+https://git.sable.moe/SableClient/sable-next";
        #     inputs.nixpkgs.follows = "nixpkgs";
        # };
    };

    outputs = {
        nixpkgs,
        nixpkgs-unstable,
        home-manager,
        nvf,
        # sable,
        ...
    }:
        let
            roslynOverlay = _: prev: {
                inherit (import nixpkgs-unstable {
                    system = prev.stdenv.hostPlatform.system;
                }) roslyn-ls;
            };

            username = import ./vars/username;

            makeHostConfig = hostName: nixpkgs.lib.nixosSystem {
                system = "x86_64-linux";
                modules = [
                    ./hosts/${hostName}/configuration
                    ./hosts/${hostName}/hardware-configuration.nix
                    ./system/common
                    home-manager.nixosModules.home-manager {
                        home-manager = {
                            users.${username} = import ./hosts/${hostName}/home;
                            # extraSpecialArgs = {
                            #     inherit sable;
                            # };
                            sharedModules = [
                                nvf.homeModules.default
                            ];
                        };
                    }
                    {
                        nixpkgs.overlays = [
                            roslynOverlay
                        ];
                    }
                ];
            };
        in {
            nixosConfigurations = {
                pc = makeHostConfig "pc";
                laptop = makeHostConfig "laptop";
            };
        };
}
