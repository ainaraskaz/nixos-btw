{ config, pkgs, ...}:

{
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
	programs.waybar = {
		enable = true;
		systemd = {
			enable = true;	
		};
		style = ./config/waybar/style.css;
		settings = [{
			layer = "top";
			position = "top";
			height = 30;
			modules-left = [];
			modules-center = [ "niri/workspaces" ];
			modules-right = [];
			
			"niri/workspaces" = {
				all-outputs = true;
				format = "{icon}";
				format-icon = {
					browser = ""; 	
				};
			};
			"battery" =  {
			    bat = "BAT2";
			    interval = 60;
			    states = {
			        warning = 30;
			        critical = 15;
			    };
			    format = "{capacity}% {icon}";
			    max-length = 25;
			};
		}];       	
	};                	
                          	
                          	
}                         	
                          	
