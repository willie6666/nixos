{
  config,
  pkgs,
  inputs,
  pkgs-unstable,
  ...
}:

let
  system = pkgs.stdenv.hostPlatform.system;

  catppuccinGtk = pkgs.magnetic-catppuccin-gtk.override {
    accent = [ "blue" ];
    shade = "dark";
    size = "standard";
    tweaks = [ ];
  };
in
{
  home = {
    username = "willie";
    homeDirectory = "/home/willie";
    stateVersion = "26.05";

    packages = with pkgs; [
      inputs.zen-browser.packages.${system}.default

      foot

      kdePackages.filelight

      steamcmd

      pkgs-unstable.opencode
      inputs.claude-code.packages.${system}.default

      blender
      blockbench
      pkgs-unstable.godot

      scrcpy
      wireshark
      tcpdump

      (pkgs-unstable.rustdesk-flutter.overrideAttrs (old: {
        buildInputs = (old.buildInputs or []) ++ [
          pkgs-unstable.libsodium
          pkgs-unstable.libgit2
        ];
      }))

      pkgs-unstable.jetbrains.idea
      prismlauncher

      pkgs-unstable.spotify
      pkgs-unstable.vesktop
      swayidle
      proton-vpn
      solaar

      pkgs-unstable.android-studio

      inputs.antigravity-nix.packages.${system}.google-antigravity-cli

      dbeaver-bin

      pkgs-unstable.burpsuite

      catppuccin-kvantum
      catppuccin-cursors.mochaBlue
      catppuccin-papirus-folders
      catppuccinGtk

      aseprite
      handbrake
      vinegar

      (pkgs-unstable.rojo.overrideAttrs (old: {
        buildInputs = (old.buildInputs or []) ++ [ zstd ];
      }))
      pkgs-unstable.luau-lsp
      pkgs-unstable.stylua
      pkgs-unstable.selene

      nodejs_26

      pkgs-unstable.umu-launcher

      nmap

      mcp-language-server
      pkgs-unstable.ctx7

      (python314.withPackages (ps: [
        ps.pyyaml
      ]))

      pkgs-unstable.pi-coding-agent
      pkgs-unstable.cursor-cli

      incus

      pkgs-unstable.code-cursor
      (pkgs-unstable.lan-mouse.overrideAttrs (old: {
        buildInputs = (old.buildInputs or []) ++ [
          libgit2
        ];
      }))

      pkgs-unstable.heroic

      inputs.llm-agents.packages.${system}.claude-desktop

      inputs.llm-agents.packages.${system}.chatgpt

      remmina

      moonlight-qt

      (pkgs-unstable.codex.overrideAttrs (old: {
        buildInputs = (old.buildInputs or []) ++ [
          pkgs-unstable.aws-lc
          pkgs-unstable.zstd
          pkgs-unstable.oniguruma
          pkgs-unstable.sqlite
        ];
      }))
    ];
  };

  # ── Catppuccin ────────────────────────────────────────────────────────────

  catppuccin = {
    enable = true;
    flavor = "mocha";
    accent = "blue";
  };

  # ── GTK ───────────────────────────────────────────────────────────────────

  gtk = {
    enable = true;

    theme = {
      name = "Catppuccin-GTK-Blue-Dark";
      package = catppuccinGtk;
    };

    cursorTheme = {
      name = "catppuccin-mocha-blue-cursors";
      package = pkgs.catppuccin-cursors.mochaBlue;
      size = 24;
    };

    colorScheme = "dark";
  };

  # ── Qt ────────────────────────────────────────────────────────────────────

  qt = {
    enable = true;
    platformTheme.name = "qtct";

    style = {
      name = "kvantum";
    };
  };

  catppuccin.kvantum = {
    enable = true;
    flavor = "frappe";
    accent = "blue";
    apply = true;
  };

  catppuccin.qt5ct = {
    enable = true;
    flavor = "frappe";
    accent = "blue";
  };

  # ── OBS Studio ────────────────────────────────────────────────────────────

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

  # ── Swayidle ──────────────────────────────────────────────────────────────

  # services.swayidle = {
  #   enable = true;
  #
  #   timeouts = [
  #     {
  #       timeout = 300;
  #       command =
  #         "${inputs.noctalia.packages.${system}.default}/bin/noctalia-shell "
  #         + "ipc call lockScreen lock";
  #     }
  #     {
  #       timeout = 305;
  #       command = "${pkgs.niri}/bin/niri msg action power-off-monitors";
  #     }
  #   ];
  #
  #   events = {
  #     before-sleep =
  #       "${inputs.noctalia.packages.${system}.default}/bin/noctalia-shell "
  #       + "ipc call lockScreen lock";
  #   };
  # };

  # ── MPV ───────────────────────────────────────────────────────────────────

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

  # ── Direnv ────────────────────────────────────────────────────────────────

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  # ── Steam Desktop Entry ──────────────────────────────────────────────────

  xdg.desktopEntries.steam = {
    name = "Steam";
    comment = "Application for managing and playing games on Steam";

    exec = "env GDK_SCALE=2 GDK_DPI_SCALE=0.625 steam %U";

    icon = "steam";
    terminal = false;
    type = "Application";

    categories = [
      "Network"
      "FileTransfer"
      "Game"
    ];

    mimeType = [
      "x-scheme-handler/steam"
      "x-scheme-handler/steamlink"
    ];

    settings.Keywords = "Games";
  };

  programs.home-manager.enable = true;
}
