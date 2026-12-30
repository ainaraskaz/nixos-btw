{ config, pkgs, ... }:
{
  programs.nix-ld.enable = true;
  services.tailscale = {
    enable = true;
  };
  environment.systemPackages = with pkgs; [
    zip
    unzip
    mpv
    bat
    imv
    ffmpeg
    grim
    slurp
    wl-clipboard
    man-pages
    man-pages-posix
    valgrind
    jq
    p7zip
    wine64
    winetricks
    xwayland
    protonup-qt
    mesa
    mesa-demos
    wget
    unrar
    strongswan
    dnsmasq
    swtpm
    btop
    dpkg
    tailscale
    dig
  ];

}
