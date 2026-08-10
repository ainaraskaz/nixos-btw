{ config, pkgs, ... }:
{
	programs.tmux={
	enable = true;
	baseIndex = 1;
	clock24 = true;
	keyMode = "vi";
	shortcut = "s";
	extraConfig = "set -g status-bg white
		set -g status-fg black";
	terminal = "screen-256color";
	};
}
