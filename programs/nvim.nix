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
    rust-analyzer
    pyright

    #formatters
    nixfmt
    stylua
    csharpier
    prettier
    prettierd
    eslint_d
    mbake
    rustfmt
    black
  ];
  programs.neovim = {
    enable = true;
    vimAlias = true;
    defaultEditor = true;
  };
}
