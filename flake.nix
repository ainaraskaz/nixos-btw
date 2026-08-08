{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager = {
    	url = "github:nix-community/home-manager/release-26.05";
	inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {self, nixpkgs, home-manager}: {
  	nixosConfigurations.nixos-btw = nixpkgs.lib.nixosSystem  {
		modules = [ ./configuration.nix ];
	};
  };
 }
