# NixOS 設定

```
flake.nix            inputs 與 nixosConfigurations.nixos
hosts/nixos/         這台機器專屬：開機、顯卡、磁碟、Wi-Fi、自訂核心模組
modules/             系統層級設定（desktop/ 為桌面環境）
home/                Home Manager（使用者套件、主題、程式設定、noctalia）
```

套用：

```sh
sudo nixos-rebuild switch --flake /etc/nixos#nixos
```

- 新增的檔案要先 `git add`，flake 才看得到。
- 重新產生硬體設定時不要寫到根目錄，改用：
  `nixos-generate-config --show-hardware-config > hosts/nixos/hardware-configuration.nix`
  （手動加的磁碟、核心模組放在同目錄的 `storage.nix`、`boot.nix`，不會被覆蓋。）
- noctalia 版本跟著 `nixpkgs-unstable`：`nix flake update nixpkgs-unstable` 會一起更新
  其他 unstable 套件。
