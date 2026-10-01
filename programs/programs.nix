{ config, pkgs, ... }:
{
  programs.steam = {
    enable = true;
  };
  programs.gamemode = {
    enable = true;
  };
  programs.virt-manager = {
    enable = true;
  };
  users.groups.libvirtd.members = [ "ainaras" ];
  virtualisation.spiceUSBRedirection.enable = true;
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      swtpm.enable = true; # Enables software TPM emulation
    };
  };
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;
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
    lutris
    protonplus
  ];

}
