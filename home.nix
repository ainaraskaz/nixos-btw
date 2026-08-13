{ config, pkgs, ... }:

{
imports =[
./modules/terminal.nix
./modules/desktop.nix
./modules/nvim.nix
];
	home.username = "ainaras";
	home.homeDirectory = "/home/ainaras";
	programs.git = {
		enable = true;
		settings ={
		user = {
		name = "ainaras";
		email = "ainaras448@gmail.com";
		};
		};
	};
	home.pointerCursor = {
  gtk.enable = true;
  name = "phinger-cursors-dark"; 
  package = pkgs.phinger-cursors;
  size = 32; 
};

	home.file.".config/hypr".source = config.lib.file.mkOutOfStoreSymlink ./dots/hypr;
	home.file.".config/waybar".source = config.lib.file.mkOutOfStoreSymlink ./dots/waybar;
	home.file.".config/nvim".source = config.lib.file.mkOutOfStoreSymlink ./dots/nvim;
    home.stateVersion = "26.05";
    programs.home-manager.enable = true;
}

