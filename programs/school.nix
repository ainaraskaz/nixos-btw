{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    onlyoffice-desktopeditors
    libreoffice
    anki
  ];

}
