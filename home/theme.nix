{ pkgs, ... }:

let
  catppuccinGtk = pkgs.magnetic-catppuccin-gtk.override {
    accent = [ "blue" ];
    shade = "dark";
    size = "standard";
    tweaks = [ ];
  };
in
{
  home.packages = with pkgs; [
    catppuccin-kvantum
    catppuccin-cursors.mochaBlue
    catppuccin-papirus-folders
    catppuccinGtk
  ];

  # ── Catppuccin ──
  catppuccin = {
    enable = true;
    flavor = "mocha";
    accent = "blue";

    kvantum = {
      enable = true;
      flavor = "frappe";
      accent = "blue";
      apply = true;
    };

    qt5ct = {
      enable = true;
      flavor = "frappe";
      accent = "blue";
    };
  };

  # ── GTK ──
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

  # ── Qt ──
  qt = {
    enable = true;
    platformTheme.name = "qtct";
    style.name = "kvantum";
  };
}
