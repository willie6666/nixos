# hardware-configuration.nix 以外、手動加上的磁碟設定
{ lib, ... }:

{
  fileSystems."/storage" = {
    device = "/dev/disk/by-uuid/64337ddc-958e-481e-aa1b-bb605115bd6c";
    fsType = "ext4";
    options = [ "defaults" "nofail" "x-systemd.device-timeout=5s" ];
  };

  # mkAfter：維持原本順序，swap 分割區排在 swapfile 前面
  swapDevices = lib.mkAfter [
    {
      device = "/var/lib/swapfile";
      size = 32768;
    }
  ];
}
