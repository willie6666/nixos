{ pkgs, ... }:

{
  programs.fish.enable = true;
  environment.shells = [ pkgs.fish ];

  users.users.willie = {
    isNormalUser = true;
    description = "willie";
    extraGroups = [ "networkmanager" "wheel" "docker" "libvirtd" "ydotool" "wireshark" "uinput" "video" "render" "dialout" ];
    shell = pkgs.fish;
  };

  users.groups.plugdev = { };
}
