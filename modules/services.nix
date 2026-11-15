{ config, lib, pkgs, pkgs-unstable, ... }:

{
  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Power Management
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Disk & File Systems
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  # Printing
  services.printing.enable = true;
  
  # MIME support
  xdg.mime.enable = true;

  services.pcscd.enable = true;

  hardware.logitech.wireless.enable = true;

  services.gnome.gnome-keyring.enable = true;
  services.cloudflare-warp = {
    enable = true;
    package = pkgs-unstable.cloudflare-warp;
  };

  systemd.services.cloudflare-warp.serviceConfig.BindReadOnlyPaths = [
    "${lib.getExe pkgs.nftables}:/usr/sbin/nft"
  ];

  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };

  systemd.user.services.sunshine.environment = {
    LIBVA_DRIVER_NAME = "iHD";
  };

  services.avahi = {
    enable = true;
    publish = {
      enable = true;
      userServices = true;
    };
  };

  services.udev.extraRules = ''
    KERNEL=="uinput", MODE="0660", GROUP="input", SYMLINK+="uinput"
    KERNEL=="uhid", SUBSYSTEM=="misc", MODE="0660", GROUP="uinput"
  '';
  
  services.udev.packages = [
    pkgs.libfido2
  ];
}