{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager = {
    	url = "github:nix-community/home-manager/release-26.05";
	inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
    url = "github:NotAShelf/nvf";
    inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {self, nixpkgs, home-manager, nvf, ...} @ inputs: {
  	nixosConfigurations.nixos-btw = nixpkgs.lib.nixosSystem  {
		system = "x86_64-linux";
		modules = [
		./configuration.nix
		home-manager.nixosModules.default
		nvf.nixosModules.default
		{
			home-manager = {
			useGlobalPkgs = true;
			useUserPackages = true;
			extraSpecialArgs = {inherit inputs;};
			users.ainaras = ./home.nix;
			};
		}
		];
		
	};
  };
 }
