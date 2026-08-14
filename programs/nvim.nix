 {config, pkgs, ... }:
 {
 	environment.systemPackages = with pkgs; [
 	tree-sitter
	nil
	];
	programs.neovim = {
	enable = true;
	vimAlias = true;
	defaultEditor = true;
	};
 }
