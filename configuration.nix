{
  inputs,
  config,
  pkgs,
  ...
}:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Vilnius";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable niri.
  programs.niri.enable = true;
  services.getty.autologinUser = "ainaras";
  services.dbus.enable = true;
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    corefonts
  ];

  # Configure keymap in X11

  # Enable sound with pipewire.
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };
  users.users.ainaras = {
    isNormalUser = true;
    description = "ainaras";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "libvirtd"
    ];
    shell = pkgs.zsh;
    ignoreShellProgramCheck = true;
    packages = with pkgs; [
    ];
  };

  programs.firefox.enable = true;
  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };
  programs.gamemode.enable = true;
  programs.uwsm = {
    enable = true;
    waylandCompositors = {
      niri = {
        prettyName = "niri";
        comment = "Niri compositor managed with uwsm";
        binPath = "/run/current-system/sw/bin/niri";
      };
    };
  };
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate = true;
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr
    ];
  };
  # List packages installed in system profile. To search, run:
  environment.systemPackages = with pkgs; [
    git
    fuzzel
    btop
    wget
    xwayland
    xwayland-satellite
    bat
    wofi
    mako
    kdePackages.polkit-kde-agent-1
    xdg-desktop-portal
    xdg-desktop-portal-wlr
    xdg-desktop-portal-gnome
    xdg-desktop-portal-gtk
    wlr-protocols
    discord
    swaybg
    gcc
    swaylock
    swayidle
    onlyoffice-desktopeditors
    onlyoffice-documentserver
    sqlite
    go
    gopls
    fastfetch
    wine
    heroic
    spotify
    fzf
    ripgrep
    wl-clipboard
    fd
    mpv
    imv
    kdePackages.dolphin
    openfortivpn
    jetbrains.idea
  ];
  nix = {
    gc = {
      automatic = true;
      options = "--delete-older-than 7d";
    };
    optimise.automatic = true;
  };
  virtualisation.docker = {
    enable = true;
  };
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  system.stateVersion = "25.11"; # Did you read the comment?

}
