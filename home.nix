{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    waybar
    dconf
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
      				niri 
      			fi
      		'';
    loginExtra = ''
      			if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
      				exec uwsm start -S niri.desktop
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
  programs.waybar = {
    enable = true;
    style = ./config/waybar/style.css;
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
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    extraLuaConfig = ''
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.tabstop = 2
      vim.opt.shiftwidth = 2
      vim.opt.expandtab = true
      vim.opt.termguicolors = true
      vim.opt.cursorline = true
      vim.opt.scrolloff = 999
      vim.opt.clipboard = "unnamedplus"
      vim.cmd("colorscheme moonfly")

      require("oil").setup()
      require("mini.pairs").setup()
      require("mini.surround").setup()
      require("lualine").setup()

      vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
    '';
    plugins = with pkgs.vimPlugins; [
      vim-nix
      vim-moonfly-colors
      blink-cmp
      mini-pairs
      mini-surround
      nvim-fzf
      oil-nvim
      nvim-web-devicons
      {
        plugin = lualine-nvim;
      }
      {
        plugin = nvim-treesitter.withPlugins (plugins: with plugins;[
          tree-sitter-nix
          tree-sitter-lua

          tree-sitter-javascript
          tree-sitter-typescript
          tree-sitter-bash
          tree-sitter-perl
          tree-sitter-python
          tree-sitter-go
          tree-sitter-cpp
          tree-sitter-json

        ]);
        type = "lua";
        config = ''
          require("nvim-treesitter.configs").setup({
            highlights = {
              enable = true
            },
            indent = {
              enable = true
            },
          })
        '';
      }
      

    ];
    extraPackages = with pkgs; [
      wl-clipboard
      nil
      ripgrep
      fzf
      fd
    ];

  };

  home.file.".config/niri".source = ./config/niri;
}                         	
