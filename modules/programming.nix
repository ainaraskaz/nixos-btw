{ config, pkgs, ... }:
{
	programs.neovim = {
		enable = true;
		defaultEditor = true;
		vimAlias = true;
	};
	programs.neovim.defaultEditor = true;
}
