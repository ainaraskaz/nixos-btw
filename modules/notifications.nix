{ config, pkgs, ... }:
{
	services.mako = {
		enable = true;
		package = pkgs.makeko;
		settings = {
      background-color = "#000000";
      border-color = "#FFFFFF";
      default-timeout = 3000;
    };
	};
}
