{
  options,
  pkgs,
  pkgs-unstable,
  ...
}:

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

  # ── Discord Phoenix + Sunbird ──
  programs.nixcord = {
    enable = true;
    discord.enable = false;
    discord.phoenix = {
      enable = true;
      sunbird = {
        enable = true;
      #   # Sunbird 的 Wasmtime 需要 Rust 1.97 以上，只替換編譯工具鏈。
        package = options.programs.nixcord.discord.phoenix.sunbird.package.default.override {
          rustPlatform = pkgs.makeRustPlatform { inherit (pkgs-unstable) cargo rustc; };
        };
      #   config.plugins = {
      #     call-timer.enable = true;
      #     ctrl-enter-send.enable = true;
      #   };
      };
    };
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
