{ lib, pkgs, pkgs-unstable, ... }:

{
  networking.networkmanager.enable = true;

  networking.firewall = {
    enable = true;
    checkReversePath = false;
    trustedInterfaces = [ "virbr0" ];
  };

  services.avahi = {
    enable = true;
    publish = {
      enable = true;
      userServices = true;
    };
  };

  services.cloudflare-warp = {
    enable = true;
    package = pkgs-unstable.cloudflare-warp;
  };

  systemd.services.cloudflare-warp.serviceConfig.BindReadOnlyPaths = [
    "${lib.getExe pkgs.nftables}:/usr/sbin/nft"
  ];
}
