 {config, pkgs, lib, ... }:
 {
	programs.neovim = {
	enable = true;
	vimAlias = true;
	defaultEditor = true;
	package = pkgs.neovim;
	};
 }
