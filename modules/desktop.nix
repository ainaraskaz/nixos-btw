{ config, pkgs, ... }:
{
	services.mako = {
		enable = true;
		package = pkgs.mako;
		settings = {
      background-color = "#000000";
      border-color = "#FFFFFF";
      default-timeout = 3000;
    };
	};
	programs.bemenu = {
	enable = true;
	package = pkgs.bemenu;
	settings = {
	line-height = 28;
	prompt = "daryk duris";
	binding = "vim";
	ignore-case = true;
	bottom = true;
	fn = "Iosevka Nerd Font";
	};
	};
}
