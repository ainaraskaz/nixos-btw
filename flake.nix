{
	description = "simple flake";

	inputs = {
		nixpkgs.url = "nixpkgs/nixos-unstable";
		hyprland.url = "github:hyprwm/Hyprland";
		hyprland-plugins = {
			url = "github:hyprwm/hyprland-plugins";
			inputs.hyprland.follows = "hyprland";
		};
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";

		};	
	};

	outputs = { self, nixpkgs, home-manager, ... } @ inputs: {
		nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			specialArgs = { inherit inputs; };
			modules = [
				./configuration.nix
				home-manager.nixosModules.home-manager
				{
					home-manager = {
						useGlobalPkgs = true;
						useUserPackages = true;
						users.ainaras = import ./home.nix;
						backupFileExtension = "backup";
					};
				}
			];
		};

	};

}
