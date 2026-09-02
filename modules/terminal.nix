{ config, pkgs, ... }:
{
  programs.tmux = {
    enable = true;
    baseIndex = 1;
    clock24 = true;
    keyMode = "vi";
    shortcut = "s";
    extraConfig = "set -g status-bg white
		set -g status-fg black";
    terminal = "screen-256color";
  };
  programs.kitty = {
    enable = true;
    font = {
      name = "Iosevka Nerd Font";
      package = pkgs.iosevka;
      size = 14;
    };
    settings = {
      enable_audio_bell = false;
      mouse_hide_wait = "-1.0";
      shell = "fish";
    };
  };
  programs.fish = {
    enable = true;
    package = pkgs.fish;
    shellAbbrs = {
      cat = "bat";
      nrw = "sudo nixos-rebuild switch --flake --impure";
      cdn = "cd ~/nixos-btw";
    };
    shellAliases = {
    };
    interactiveShellInit = "set fish_greeting 
    devenv hook fish | source";
  };
}
