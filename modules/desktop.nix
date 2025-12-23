{ config, pkgs, ... }:
{
  programs.waybar = {
    enable = true;
    style = ../config/waybar/style.css;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 30;
        modules-left = [ "clock" ];
        modules-center = [ "niri/workspaces" ];
        modules-right = [
          "niri/language"
          "battery"
          "tray"
        ];
        "niri/language" = {
          format = "{short}";
        };
        "clock" = {
          format = "{:%a, %b %d %Y | %H:%M}";
        };
      };
    };
  };
  gtk = {
    enable = true;
    theme = {
      name = "Adwaite-dark";
      package = pkgs.gnome-themes-extra;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };
  qt = {
    enable = true;
    style = {
      name = "adwaita-dark";
    };
  };
  dconf = {
    enable = true;
    settings = {
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
      };
    };
  };
}
