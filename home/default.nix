{ inputs, ... }:

{
  imports = [
    inputs.nixcord.homeModules.nixcord
    ./packages.nix
    ./noctalia.nix
    ./theme.nix
    ./programs.nix
  ];

  home = {
    username = "willie";
    homeDirectory = "/home/willie";
    stateVersion = "26.05";
  };

  programs.home-manager.enable = true;
}
