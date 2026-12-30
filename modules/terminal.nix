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
      shell = "zsh";
      term = "xterm-256color";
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
      msosa = "steam-run '/home/ainaras/Magic Systems of Systems Architect/bin/msosa'";
    };
    interactiveShellInit = "set fish_greeting 
    ";
  };
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      ll = "ls -l";
      edit = "sudo -e";
      nrs = "sudo nixos-rebuild switch --flake --impure";
      #msosa = "steam-run \"/home/ainaras/Magic Systems of Systems Architect/bin/msosa\"";
      #msosa = "nix-shell '/home/ainaras/Magic Systems of Systems Architect/shell.nix' --run 'bin/msosa'";
      msosa = "cd \"/home/ainaras/Magic Systems of Systems Architect\" && nix-shell shell.nix --run bin/msosa";
      vpn-off = "sudo tailscale set --exit-node=";
      vpn-on = "sudo tailscale set --exit-node=homelab";
      cat = "bat";
      cdn = "cd ~/nixos-btw";
      camera = "~/nixos-btw/scripts/camera";
    };

    history.size = 10000;
    history.ignoreAllDups = true;
    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [
        "git"
      ];
    };
  };
}
