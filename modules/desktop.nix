{ config, pkgs, ... }:
{
  programs.fuzzel = {
    enable = true;
    settings = {
      colors = {
        background = "000000ff";
        text = "ffffffff";
        promt = "ffffffff";
        input = "ffffffff";
        border = "ffffffff";
      };
    };
  };
  services.mako = {
    enable = true;
    settings = {
      background-color = "#000000";
      border-color = "#FFFFFF";
      default-timeout = 3000;
    };
  };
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
