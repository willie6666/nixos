{ pkgs, pkgs-unstable, inputs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
  llm-agents = inputs.llm-agents.packages.${system};

  # 設定需與 cache.nixos-cuda.org 的建置方式一致，才能用到它的快取。
  pkgs-cuda = import inputs.nixpkgs {
    inherit system;

    config = {
      allowUnfree = true;
      cudaSupport = true;
    };
  };
in
{
  home.packages = with pkgs; [
    # ── 瀏覽器與通訊 ──
    inputs.zen-browser.packages.${system}.default
    pkgs-unstable.vesktop
    proton-vpn

    # ── 終端機與桌面工具 ──
    foot
    kdePackages.filelight
    swayidle
    solaar

    # ── AI 工具 ──
    inputs.claude-code.packages.${system}.default
    llm-agents.claude-desktop
    llm-agents.chatgpt
    llm-agents.opencode-desktop
    llm-agents.antigravity-hub
    pkgs-unstable.opencode
    pkgs-unstable.codex
    pkgs-unstable.cursor-cli
    pkgs-unstable.pi-coding-agent
    inputs.antigravity-nix.packages.${system}.google-antigravity-cli
    mcp-language-server
    pkgs-unstable.ctx7

    # ── 開發 ──
    # IDEA 2026.3 用 Java FFM 載入 libsecret，只看 LD_LIBRARY_PATH（nixpkgs 只設了 jna.library.path），
    # 不包一層的話 Passwords 無法用 native Keychain（gnome-keyring）
    (pkgs.symlinkJoin {
      name = "intellij-idea-with-libsecret";
      paths = [ pkgs-unstable.intellij-idea ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/intellij-idea \
          --prefix LD_LIBRARY_PATH : ${pkgs.lib.makeLibraryPath [ pkgs-unstable.libsecret ]}
      '';
    })
    pkgs-unstable.code-cursor
    dbeaver-bin
    nodejs_26
    (python314.withPackages (ps: [ ps.pyyaml ]))
    incus
    scrcpy

    # ── 遊戲開發（Godot / Roblox）──
    pkgs-unstable.godot
    vinegar
    pkgs-unstable.rojo
    pkgs-unstable.luau-lsp
    pkgs-unstable.stylua
    pkgs-unstable.selene

    # ── 遊戲與串流 ──
    steamcmd
    prismlauncher
    pkgs-unstable.heroic
    pkgs-unstable.umu-launcher
    moonlight-qt

    # ── 遠端與輸入分享 ──
    pkgs-unstable.rustdesk-flutter
    remmina
    pkgs-unstable.deskflow

    # ── 影音與創作 ──
    pkgs-unstable.spotify
    # 含 CUDA／OptiX 核心檔的版本，直接從 cache.nixos-cuda.org 下載。
    # 不要再加 override，否則 hash 對不上快取，會變成在本機編譯。
    pkgs-cuda.blender
    blockbench
    aseprite
    handbrake

    # ── 網路分析與資安 ──
    wireshark
    tcpdump
    nmap
    pkgs-unstable.burpsuite
  ];
}
