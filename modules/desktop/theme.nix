{ pkgs, ... }:

{
  # 讓 system-level Qt apps（包含 polkit-kde-agent）也能找到
  # qt5ct / qt6ct 以及 Kvantum plugins。
  # 實際的 Catppuccin theme 由 Home Manager 設定（home/theme.nix）。
  qt = {
    enable = true;
    platformTheme = "qt5ct";
    style = "kvantum";
  };

  environment.systemPackages = with pkgs; [
    kdePackages.qtsvg
    kdePackages.qt6ct
    kdePackages.qt5compat
    kdePackages.qtdeclarative
    kdePackages.qtwayland
    kdePackages.qqc2-desktop-style
    kdePackages.breeze-gtk
    gnome-themes-extra
    glib
    gsettings-desktop-schemas
    (catppuccin-gtk.override { accents = [ "blue" ]; variant = "mocha"; })
  ];
}
