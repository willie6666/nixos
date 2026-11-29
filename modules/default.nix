# 系統層級、與特定硬體無關的設定
{ ... }:

{
  imports = [
    ./nix.nix
    ./locale.nix
    ./users.nix
    ./desktop
    ./audio.nix
    ./networking.nix
    ./services.nix
    ./virtualisation.nix
    ./gaming.nix
    ./packages.nix
    ./nix-ld.nix
  ];
}
