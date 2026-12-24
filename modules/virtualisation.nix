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

  # NixOS 26.11 要求每個外部核心模組附 .ko.cer，但 nixpkgs 的 vmware 模組還沒有
  # （NixOS/nixpkgs#599366）。改用 Kbuild 的 modules_install 產生；上游修好後可移除。
  nixpkgs.overlays = [
    (final: prev: {
      kernelPackagesExtensions = prev.kernelPackagesExtensions ++ [
        (kfinal: kprev: {
          vmware = kprev.vmware.overrideAttrs {
            installPhase = ''
              runHook preInstall
              for module in vmmon vmnet; do
                make -C ${kfinal.kernel.dev}/lib/modules/${kfinal.kernel.modDirVersion}/build \
                  ${lib.escapeShellArgs kfinal.kernelModuleMakeFlags} \
                  M="$PWD/$module-only" INSTALL_MOD_PATH="$out" \
                  INSTALL_MOD_DIR=misc modules_install
              done
              runHook postInstall
            '';
          };
        })
      ];
    })
  ];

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
