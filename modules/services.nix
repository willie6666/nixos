{ pkgs, ... }:

{
  # ── 電源 ──
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # ── 磁碟與檔案系統 ──
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  # ── 周邊裝置 ──
  hardware.bluetooth.enable = true;
  hardware.logitech.wireless.enable = true;
  services.printing.enable = true;
  services.pcscd.enable = true;

  hardware.uinput.enable = true;
  programs.ydotool.enable = true;

  services.tailscale.enable = true;

  services.udev.extraRules = ''
    KERNEL=="uinput", MODE="0660", GROUP="input", SYMLINK+="uinput"
    KERNEL=="uhid", SUBSYSTEM=="misc", MODE="0660", GROUP="uinput"
  '';

  services.udev.packages = [ pkgs.libfido2 pkgs.openocd ];

  # ── 遠端桌面（Sunshine）──
  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };

  systemd.user.services.sunshine.environment = {
    LIBVA_DRIVER_NAME = "iHD";
  };
}
