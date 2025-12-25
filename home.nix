{ config, pkgs, ... }:

{
  imports = [
    ./modules/nvim.nix
    ./modules/desktop.nix
    ./modules/terminal.nix
    ./modules/programs.nix
  ];
  home.packages = with pkgs; [
    waybar
    dconf
    adwaita-icon-theme
    gnome-themes-extra
  ];
  home.username = "ainaras";
  home.homeDirectory = "/home/ainaras";
  home.stateVersion = "25.05";

  home.file.".config/niri".source = ./config/niri;
}
