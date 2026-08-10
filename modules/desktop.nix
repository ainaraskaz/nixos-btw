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
}
