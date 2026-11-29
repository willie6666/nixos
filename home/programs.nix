{ pkgs, ... }:

{
  # ── OBS Studio ──
  programs.obs-studio = {
    enable = true;

    package = pkgs.obs-studio.override {
      cudaSupport = true;
    };

    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-pipewire-audio-capture
      obs-gstreamer
      obs-vkcapture
    ];
  };

  # ── MPV ──
  programs.mpv = {
    enable = true;

    config = {
      profile = "gpu-hq";
      vo = "gpu";
      hwdec = "vaapi";
      gpu-api = "opengl";
      ytdl-format = "bestvideo+bestaudio";
      keep-open = true;
    };

    scripts = with pkgs.mpvScripts; [
      mpris
      uosc
      thumbfast
      autosubsync-mpv
    ];
  };

  # ── Direnv ──
  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  # ── Steam Desktop Entry ──
  # 覆蓋預設啟動項，調整 HiDPI 縮放
  xdg.desktopEntries.steam = {
    name = "Steam";
    comment = "Application for managing and playing games on Steam";
    exec = "env GDK_SCALE=2 GDK_DPI_SCALE=0.625 steam %U";
    icon = "steam";
    terminal = false;
    type = "Application";
    categories = [ "Network" "FileTransfer" "Game" ];
    mimeType = [
      "x-scheme-handler/steam"
      "x-scheme-handler/steamlink"
    ];
    settings.Keywords = "Games";
  };
}
