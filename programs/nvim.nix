{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    tree-sitter
    fzf
    fd
    ripgrep

    #LSPs
    nixd
    roslyn-ls
    lua-language-server
    vtsls
    vue-language-server

    #formatters
    nixfmt
    stylua
    csharpier
    prettier
    prettierd
    eslint_d
    mbake
  ];
  programs.neovim = {
    enable = true;
    vimAlias = true;
    defaultEditor = true;
  };
}
