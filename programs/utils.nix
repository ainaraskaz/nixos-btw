{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    zip
    unzip
    mpv
    bat
    imv
    fcrackzip
  ];

}
