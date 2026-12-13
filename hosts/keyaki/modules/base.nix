{pkgs, ...}: {
  nixpkgs.config = {
    permittedInsecurePackages = [];
    problems.handlers."gtk+".broken = "ignore";
  };
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking = {
    networkmanager.enable = true;
    firewall.enable = true;
  };

  time.timeZone = "Europe/Moscow";

  nix = {
    settings = {
      trusted-users = ["tvrz"];

      max-jobs = 2;
      cores = 4;
      auto-optimise-store = true;

      min-free = 3 * 1024 * 1024 * 1024;
      max-free = 8 * 1024 * 1024 * 1024;
    };

    daemonCPUSchedPolicy = "batch";
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };

  systemd.services.nix-daemon.serviceConfig = {
    CPUWeight = 50;
    IOWeight = 50;
  };

  zramSwap = {
    enable = true;
    memoryPercent = 25;
  };
  services.fstrim.enable = true;

  programs = {
    mtr.enable = true;
    nh = {
      enable = true;
      flake = "/home/tvrz/nixos";
    };
  };

  environment.systemPackages = with pkgs; [
    pciutils
    usbutils
    lm_sensors
    util-linux
  ];
}
