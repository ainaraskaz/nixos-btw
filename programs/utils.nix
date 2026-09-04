{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    zip
    unzip
    mpv
    bat
    imv
    fcrackzip
    ffmpeg
    grim
    slurp
    wl-clipboard
  ];

}
