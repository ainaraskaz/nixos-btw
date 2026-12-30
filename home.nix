{ config, pkgs, ... }:
let
  dotfiles = "${config.home.homeDirectory}/nixos-btw/dots";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    nvim = "nvim";
    waybar = "waybar";
    hypr = "hypr";
  };
in
{
  imports = [
    ./modules/terminal.nix
    ./modules/desktop.nix
    ./modules/emacs.nix
  ];
  home.username = "ainaras";
  home.homeDirectory = "/home/ainaras";
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "ainaras";
        email = "ainaras448@gmail.com";
      };
    };
  };
  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = "ainaras";
        email = "ainaras448@gmail.com";
      };
    };
  };
  dconf.settings = {
    "org/virt-manager/virt-manager/connections" = {
      autoconnect = [ "qemu:///system" ];
      uris = [ "qemu:///system" ];
    };
  };
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    name = "phinger-cursors-dark";
    package = pkgs.phinger-cursors;
    size = 32;
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };
  home.sessionVariables.BROWSER = "firefox";
  gtk = {
    enable = true;
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };
  programs = {
    direnv = {
      enable = true;
      enableBashIntegration = true; # see note on other shells below
      nix-direnv.enable = true;
    };

    bash.enable = true; # see note on other shells below
  };
  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
}
