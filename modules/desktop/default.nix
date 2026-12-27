{ pkgs, ... }:

{
  imports = [
    ./portal.nix
    ./fonts.nix
    ./theme.nix
  ];

  # ── Display Manager & Compositor ──
  services.xserver.enable = true;
  services.xserver.xkb.layout = "us";

  services.displayManager.noctalia-greeter = {
    enable = true;

    settings = {
      session.default = "Umbriel";

      cursor = {
        theme = "Bibata-Modern-Ice";
        size = 24;
        path = "${pkgs.bibata-cursors}/share/icons";
      };
    };
  };

  # Umbriel 用官方 flake 的模組（在 flake.nix 匯入），設定檔在 ~/.config/umbriel。
  programs.umbriel.enable = true;
  services.displayManager.defaultSession = "umbriel";

  # 保留 niri 當備用 session，可在登入畫面選擇。
  programs.niri.enable = true;
  programs.dconf.enable = true;
  services.flatpak.enable = true;
  xdg.mime.enable = true;

  # ── Keyring / Polkit ──
  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  environment.systemPackages = with pkgs; [
    wl-clipboard
    cliphist
    xwayland-satellite
    libnotify
    wl-mirror
    labwc
    shared-mime-info
    xdg-utils

    # KDE 應用與元件
    kdePackages.dolphin
    kdePackages.kio
    kdePackages.kio-fuse
    kdePackages.kio-extras
    kdePackages.kservice
    kdePackages.kirigami
    kdePackages.kquickcharts
    kdePackages.ksystemstats
    kdePackages.libksysguard
    kdePackages.plasma-systemmonitor
    kdePackages.gwenview
    kdePackages.ark

    # 認證
    kdePackages.polkit-kde-agent-1
  ];
}
