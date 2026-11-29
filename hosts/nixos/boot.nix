{ config, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
  boot.kernelModules = [ "v4l2loopback" "coretemp" "ntsync" ];

  # Waydroid 使用的虛擬鏡頭
  boot.extraModprobeConfig = ''
    options v4l2loopback devices=1 video_nr=10 card_label="WaydroidCam" exclusive_caps=1
  '';

  boot.kernel.sysctl."vm.max_map_count" = 8388608;

  powerManagement.cpuFreqGovernor = "performance";
}
