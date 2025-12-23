{ config, pkgs, ... }:
{
  programs.anki = {
  enable = true;
  pkgs.ankiAddons.review-heatmap;
  };
}
