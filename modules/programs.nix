{ config, pkgs, ... }:
{
  programs.anki = {
    enable = true;
    addons = with pkgs.ankiAddons;[
      review-heatmap
    ];
  };
  programs.yazi.enable = true;
}
