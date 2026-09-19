{ config, pkgs, ... }:
{
  programs.steam = {
    enable = true;
  };
  programs.gamemode = {
    enable = true;
  };
  environment.systemPackages = with pkgs; [
    gimp
    steam-run
    aseprite
    discord
    spotify
    kdePackages.okular
    thunderbird
    heroic
    qbittorrent
  ];

}
