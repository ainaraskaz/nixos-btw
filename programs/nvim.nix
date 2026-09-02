{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    tree-sitter
    fzf
    fd
    ripgrep

    nixd
    lua-language-server
    nixfmt
    stylua
  ];
  programs.neovim = {
    enable = true;
    vimAlias = true;
    defaultEditor = true;
  };
}
