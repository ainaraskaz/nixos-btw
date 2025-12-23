{ config, pkgs, ... }:

{
  imports = [
    ./modules/nvim.nix
    ./modules/desktop.nix
  ];
  home.packages = with pkgs; [
    waybar
    dconf
    adwaita-icon-theme
    gnome-themes-extra
  ];
  home.username = "ainaras";
  home.homeDirectory = "/home/ainaras";
  home.stateVersion = "25.05";
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "ainaraskaz";
        email = "ainaras448@gmail.com";
      };
      init.defaultBranch = "main";
    };
  };
  programs.zsh = {
    enable = true;
    shellAliases = {
      vim = "nvim";
      cat = "bat";
    };
    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
      ];
      theme = "robbyrussell";
    };
    profileExtra = ''
      			if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
      				niri-session 
      			fi
      		'';
    loginExtra = ''
            if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
              niri-session
      			fi
      		'';

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
  };
  programs.kitty = {
    enable = true;
    font = {
      package = pkgs.nerd-fonts.jetbrains-mono;
      name = "JetbrainsMono Nerd Font";
      size = 14;
    };
    settings = {
      enable_audio_bell = false;
      background_opacity = "0.9";
    };
  };
  programs.tmux = {
    enable = true;
    baseIndex = 1;
    clock24 = true;
    shortcut = "s";
    terminal = "screen-256color";
    keyMode = "vi";
    extraConfig = "set -g status-bg white
		set -g status-fg black";
  };
  

  home.file.".config/niri".source = ./config/niri;
}
