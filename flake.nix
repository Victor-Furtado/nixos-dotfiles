{
    description = "Victor 'Stolen' Furtado Flakes";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nur.url = "github:nix-community/NUR";
        stylix.url = "github:danth/stylix";
    };


    outputs = { home-manager, nixpkgs, nur, stylix, ... }@inputs: {
        nixosConfigurations.default = nixpkgs.lib.nixosSystem {
            specialArgs = { inherit inputs; };
            modules = [
                ("./main/configuration.nix")
                ("./main/hardware-configuration.nix")
                stylix.nixosModules.stylix
                home-manager.nixosModules.home-manager
                {
                    home-manager = {
                        useUserPackages = true;
                        useGlobalPkgs = true;
                        extraSpecialArgs = { inherit inputs; };
                        users.stolen = ("./main/user.nix");
                    };
                    nixpkgs.overlays = [
                        nur.overlay
                    ];
                }
            ];
        }
    }
}