{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    onlyoffice-desktopeditors
    openfortivpn
    openfortivpn-webview
    anki
  ];

}
