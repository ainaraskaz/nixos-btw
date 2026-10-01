{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    #node
    nodejs
    bun
    pnpm
    #databases
    sqlite
    #donet stuff
    dotnet-sdk_10
    dotnet-aspnetcore_10
    dotnet-ef
    dotnet-runtime_10
    #other
    gcc
    go
    clang
    clang-tools
    jdk17
    jre17_minimal
    #utils for programming
    gnumake
    cmake
    jujutsu
    gdb
    #ides text editors
    jetbrains.rider
    jetbrains.idea
    opencode
    vscodium
    bruno
    lazygit
    cjson
    bear
  ];

}
