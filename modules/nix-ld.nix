# 讓非 Nix 打包的執行檔找得到動態函式庫
{ pkgs, ... }:

{
  programs.nix-ld.enable = true;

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
    libGLU
    libxkbcommon
    fontconfig
    freetype
    libpng
    libdrm
    expat
    ffmpeg_7-full
    alsa-lib
    libpulseaudio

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
    libxkbfile
    libbsd
    libsm
    libice
  ];
}
