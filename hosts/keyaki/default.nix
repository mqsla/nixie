{
  imports = [
    ./hardware.nix
    ./modules/base.nix
    ./modules/users.nix
    ./modules/gnome.nix
    ./modules/pipewire.nix
    ./modules/peripherals.nix
    ./modules/obs.nix
    ./modules/gaming.nix
    ./modules/sober.nix
    ./modules/bettbox.nix
  ];

  boot.loader.efi.canTouchEfiVariables = true;
  services.bootvine.enable = true;

  programs.zsh.enable = true;
  programs.zsh.ohMyZsh.theme = "bira";

  networking.hostName = "keyaki";
  system.stateVersion = "26.05";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    users.tvrz = import ./home;
  };
}
