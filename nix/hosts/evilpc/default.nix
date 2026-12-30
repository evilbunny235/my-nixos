{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
    ../hyprland-scripts.nix
  ];

  hardware = {
    xone.enable = true;
    steam-hardware.enable = true;
    wirelessRegulatoryDatabase = true;
  };

  boot.extraModprobeConfig = ''
    options cfg80211 ieee80211_regdom="NL"
    options iwlwifi power_save=0
    options iwlmvm power_scheme=1
  '';

  networking.hostName = "evilpc";

  environment = {
    systemPackages = [
      pkgs.anki-bin
      pkgs.amdgpu_top
      pkgs.geeqie
      pkgs.gimp
      pkgs.headsetcontrol
      pkgs.qpwgraph
      pkgs.kdePackages.kdenlive
      pkgs.lutris
      pkgs.mangohud
      pkgs.rusty-path-of-building
      pkgs.prismlauncher
      pkgs.qbittorrent
      pkgs.deluge
      pkgs.wineWow64Packages.waylandFull

      pkgs.jellyfin
      pkgs.jellyfin-web
      pkgs.jellyfin-ffmpeg
    ];
  };

  services.udev.packages = [ pkgs.headsetcontrol ];

  users.users.evilbunny = {
    isNormalUser = true;
    home = "/home/evilbunny";
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "docker"
      "gamemode"
    ];
  };

  programs = {
    appimage.enable = true;

    steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
      remotePlay.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };

    gamemode.enable = true;

    obs-studio = {
      enable = true;
      plugins = [ pkgs.obs-studio-plugins.obs-vaapi ];
    };

    solaar.enable = true;
  };

  services.mysql = {
    enable = true;
    package = pkgs.mysql84;
  };

  systemd.services.mysql.wantedBy = pkgs.lib.mkForce [ ];

  services.jellyfin = {
    enable = true;
    openFirewall = true;
    user = "evilbunny";
  };

  # services.printing = {
  #   enable = true;
  #   drivers = [pkgs.cnijfilter2];
  # };
  # services.avahi = {
  #   enable = true;
  #   nssmdns4 = true;
  #   openFirewall = true;
  #   publish = {
  #     enable = true;
  #     userServices = true;
  #   };
  # };

  # networking.firewall.allowedTCPPorts = [ 8211 ];
  # networking.firewall.allowedUDPPorts = [ 8211 ];
  networking.networkmanager.wifi.powersave = false;

  system.stateVersion = "23.05";
}
