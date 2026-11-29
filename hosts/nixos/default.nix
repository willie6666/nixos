# 這台機器（AORUS 筆電）的進入點。
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./graphics.nix
    ./storage.nix
    ./wifi.nix
    ./drivers/aorus-laptop
    ./drivers/iwlmvm-lar-disable
    ./drivers/rtw89-usb

    ../../modules
  ];

  networking.hostName = "nixos";

  system.stateVersion = "25.11";
}
