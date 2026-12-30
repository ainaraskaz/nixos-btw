{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    #node
    nodejs
    bun
    pnpm
    python3
    #databases
    sqlite
    #donet stuff
    dotnet-sdk_10
    dotnet-aspnetcore_10
    dotnet-ef
    dotnet-runtime_10
    #other
    gcc
    lua
    love
    luarocks
    go
    clang
    clang-tools
    jdk11
    jdk25
    jdk17
    jre11_minimal
    #utils for programming
    gnumake
    cmake
    gdb
    #ides text editors
    jetbrains.rider
    jetbrains.idea
    opencode
    claude-code
    pi-coding-agent
    vscodium
    bruno
    lazygit
    cjson
    bear
    mkcert
    rustc
    cargo
    rustfmt
    clippy
  ];

}
