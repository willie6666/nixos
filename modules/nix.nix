{ ... }:

{
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  nix.settings = {
    substituters = [
      "https://cache.nixos-cuda.org"
      "https://noctalia.cachix.org" # Umbriel
    ];
    trusted-public-keys = [
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
    auto-optimise-store = true;
    experimental-features = [ "nix-command" "flakes" ];
  };

  nixpkgs.config.allowUnfree = true;

  nixpkgs.overlays = [
    # solaar 的桌面通知測試在建置環境中會失敗
    (final: prev: {
      solaar = prev.solaar.overrideAttrs (old: {
        disabledTestPaths = (old.disabledTestPaths or [ ]) ++ [
          "tests/logitech_receiver/test_desktop_notifications.py::test_show"
          "tests/solaar/ui/test_desktop_notifications.py::test_show"
        ];
      });
    })
  ];
}
