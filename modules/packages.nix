{ config, pkgs, pkgs-unstable, inputs, system, ... }:

{
  # ── Programs ──────────────────────────────────────────────────────────────

  programs.fish.enable = true;
  programs.nix-ld.enable = true;
  programs.nix-index.enableFishIntegration = true;
  programs.nix-index-database.comma.enable = true;

  programs.steam = {
    enable = true;
    # remotePlay.openFirewall = true;      # Steam Remote Play
    # dedicatedServer.openFirewall = true; # Source Dedicated Server
  };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.noisetorch.enable = true;
  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };
  programs.gamemode.enable   = true;

  programs.virt-manager.enable = true;
  programs.ydotool.enable      = true;
  programs.wireshark.enable    = true;

  # ── Virtualisation ────────────────────────────────────────────────────────

  virtualisation.libvirtd = {
    enable = true;
    qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
  };

  virtualisation.vmware.host.enable = true;
  virtualisation.docker.enable      = true;
  virtualisation.waydroid = {
    enable = true;
    package = pkgs.waydroid-nftables;
  };

  # ── nix-ld Libraries ──────────────────────────────────────────────────────

  programs.nix-ld.libraries = with pkgs; [
    # 核心系統與基礎函式庫
    stdenv.cc.cc.lib
    glibc
    glib
    zlib
    zstd
    libz
    openssl
    curl
    libxml2
    util-linux
    icu
    dbus
    systemd

    # 圖形、字體與多媒體
    libGL
    libxkbcommon
    fontconfig
    freetype
    ffmpeg_7-full
    alsa-lib
    libGLU

    # 瀏覽器與底層網路渲染安全依賴
    nss
    nspr

    # 視窗系統：Wayland
    wayland

    # 視窗系統：X11 與 XCB 家族（含 Qt/PySide6 所需依賴）
    libxcb
    libx11
    libxcursor
    libxrandr
    libxext
    libxi
    libxrender
    libxcomposite
    libxdamage
    libxfixes
    libxcb-util
    libxcb-cursor
    libxcb-wm
    libxcb-image
    libxcb-keysyms
    libxcb-render-util
    libxtst
    libpulseaudio
    libpng
    expat
    libdrm
    libxkbfile
    libbsd

    libsm
    libice
  ];

  # ── System Packages ───────────────────────────────────────────────────────

  environment.systemPackages = with pkgs; [

    (pkgs.writeShellScriptBin "nvidia-offload" ''
      export __NV_PRIME_RENDER_OFFLOAD=1
      export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
      export __GLX_VENDOR_LIBRARY_NAME=nvidia
      export __VK_LAYER_NV_optimus=NVIDIA_only

      export VK_DRIVER_FILES=/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.json
      export LD_LIBRARY_PATH=/run/opengl-driver/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}

      exec "$@"
    '')
    
    # 核心工具
    wget
    git
    vim
    fastfetch
    file
    pciutils
    usbutils
    lzip
    pigz

    # 開發工具
    gcc
    go
    gh
    docker-buildx
    android-tools
    rkdeveloptool

    # 網路工具
    dig
    wireguard-tools
    dnsmasq
    rclone

    # 桌面工具
    pkgs-unstable.vscode
    wl-clipboard
    cliphist
    xwayland-satellite
    libnotify
    tlrc

    # KDE / Qt 元件
    kdePackages.dolphin
    kdePackages.qtsvg
    kdePackages.kio
    kdePackages.kio-fuse
    kdePackages.kio-extras
    kdePackages.kservice
    kdePackages.qt6ct
    kdePackages.qt5compat
    kdePackages.qtdeclarative
    kdePackages.qtwayland
    kdePackages.qqc2-desktop-style
    kdePackages.kirigami
    kdePackages.kquickcharts
    kdePackages.ksystemstats
    kdePackages.libksysguard
    kdePackages.plasma-systemmonitor
    kdePackages.gwenview
    kdePackages.ark

    # 主題
    kdePackages.breeze-gtk
    gnome-themes-extra
    glib
    gsettings-desktop-schemas
    (catppuccin-gtk.override { accents = [ "blue" ]; variant = "mocha"; })

    # 認證
    kdePackages.polkit-kde-agent-1

    noctalia

    # 音影與媒體
    ffmpeg-full
    crosspipe

    # CUDA
    cudatoolkit
    cudaPackages.cuda_cudart
    cudaPackages.cudnn
    nvtopPackages.full

    # 系統監控
    mission-center

    # 雜項
    shared-mime-info
    xdg-utils

    rclone

    jq
    wl-mirror

    v4l-utils


    frida-tools

    ccache
    tesseract

    lm_sensors

    labwc

    ripgrep

    nixos-firewall-tool

    iw

    pcsc-tools
  ];

  # ── 輸入法 ────────────────────────────────────────────────────────────────

  i18n.inputMethod = {
    enable = true;
    type   = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-mozc
      fcitx5-gtk
      pkgs-unstable.fcitx5-mcbopomofo
    ];
  };
}
