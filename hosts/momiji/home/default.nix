{
  agenix,
  pkgs,
  ...
}: {
  imports = [
    ./programs/zen-browser.nix
    ./programs/ghostty.nix
    ./programs/gnome.nix
    ./programs/nixcord.nix
    ./programs/easyeffects.nix
    ./programs/git.nix
    ./programs/spicetify.nix
    ./programs/minecraft.nix
    ./programs/vscode.nix
    # ./programs/zed-editor.nix
    ./programs/intellij-idea.nix
    ./programs/libreoffice.nix
    ./programs/thunderbird.nix
    ./programs/sober.nix
  ];

  home = {
    username = "yanville";
    homeDirectory = "/home/yanville";
    stateVersion = "26.05";
    packages = with pkgs; [
      audacity
      ayugram-desktop
      codex
      claude-code
      ente-auth
      keyguard
      krita
      mangohud
      rustdesk-flutter
      scrcpy
      pkgs.localPackages.clientside.truckersmp-cli
      agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
    file.".local/share/Steam/package/beta".text = "publicbeta";
    file.".local/state/MangoHud/.keep".text = "";
  };

  xdg.configFile."MangoHud/MangoHud.conf".text = ''
    legacy_layout=0
    position=top-left
    fps
    frametime
    frame_timing
    cpu_stats
    gpu_stats
    ram
    vram
    histogram
    autostart_log=1
    log_duration=0
    output_folder=/home/yanville/.local/state/MangoHud
  '';

  programs = {
    home-manager.enable = true;
  };
}
