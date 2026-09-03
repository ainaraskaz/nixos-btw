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
    #other
    gcc
    go
    gnumake
    cmake
    jujutsu
  ];

}
