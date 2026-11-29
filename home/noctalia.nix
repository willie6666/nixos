{ pkgs-unstable, ... }:

{
  # 版本跟著 nixpkgs-unstable。
  # 這裡只安裝套件，設定仍由 GUI 管理
  # （~/.config/noctalia、~/.local/state/noctalia）。
  home.packages = [ pkgs-unstable.noctalia ];
}
