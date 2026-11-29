{ ... }:

{
  programs.steam = {
    enable = true;
    # remotePlay.openFirewall = true;      # Steam Remote Play
    # dedicatedServer.openFirewall = true; # Source Dedicated Server
  };

  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };

  programs.gamemode.enable = true;
}
