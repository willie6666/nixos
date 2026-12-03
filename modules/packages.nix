# 全系統共用的工具。個人使用的應用程式放在 home/packages.nix。
{ pkgs, pkgs-unstable, ... }:

{
  programs.nix-index.enableFishIntegration = true;
  programs.nix-index-database.comma.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.noisetorch.enable = true;
  programs.wireshark.enable = true;

  environment.systemPackages = with pkgs; [
    # 核心工具
    wget
    git
    vim
    fastfetch
    file
    ripgrep
    jq
    tlrc
    lzip
    pigz

    # 硬體與系統監控
    pciutils
    usbutils
    v4l-utils
    lm_sensors
    pcsc-tools
    mission-center

    # 開發工具
    gcc
    ccache
    go
    gh
    pkgs-unstable.vscode
    android-tools
    rkdeveloptool
    frida-tools

    # 網路工具
    dig
    iw
    wireguard-tools
    dnsmasq
    rclone
    nixos-firewall-tool

    # 影音與辨識
    ffmpeg-full
    crosspipe
    tesseract

    zip
    unzip
    p7zip
  ];
}
