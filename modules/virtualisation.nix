{ lib, pkgs, ... }:

{
  virtualisation.libvirtd = {
    enable = true;
    qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
  };
  # Only use libvirt's QEMU driver; do not pull in an unused Cloud Hypervisor.
  systemd.services.virtchd = {
    enable = false;
    path = lib.mkForce [ ];
  };
  programs.virt-manager.enable = true;

  virtualisation.vmware.host.enable = true;
  virtualisation.docker.enable = true;

  virtualisation.waydroid = {
    enable = true;
    package = pkgs.waydroid-nftables;
  };

  security.sudo.extraRules = [
    {
      users = [ "willie" ];
      runAs = "root";

      commands = [
        {
          command = "${pkgs.waydroid}/bin/waydroid shell";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  environment.systemPackages = [ pkgs.docker-buildx ];
}
