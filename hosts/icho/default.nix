{pkgs, ...}: let
  keys = import ../keys.nix;
in {
  imports = [
    ./hardware.nix
    ./networking.nix
    ./modules/caddy.nix
    ./modules/mpc-bot.nix
  ];

  boot.loader = {
    grub = {
      enable = true;
      efiSupport = false;
    };

    systemd-boot.enable = false;
    efi.canTouchEfiVariables = false;
  };

  networking.hostName = "icho";

  time.timeZone = "Etc/UTC";
  i18n.defaultLocale = "C.UTF-8";

  users.users.yanville = {
    isNormalUser = true;
    extraGroups = ["wheel"];
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [keys.icho.yanville];
  };

  users.users.tvrz = {
    isNormalUser = true;
    extraGroups = ["wheel"];
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [keys.icho.tvrz];
  };

  programs.zsh = {
    enable = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      ls = "eza --icons=auto --group-directories-first";
      ll = "eza --icons=auto --group-directories-first -lah --git";

      grep = "rg --color=auto --smart-case";
      egrep = "rg --color=auto --smart-case";
      fgrep = "rg --color=auto --smart-case --fixed-strings";
    };
    ohMyZsh = {
      enable = true;
      theme = "clean";
      plugins = ["git"];
      preLoaded = ''
        [[ $USER == tvrz ]] && ZSH_THEME="bira"
      '';
    };
  };

  systemd.tmpfiles.rules = [
    "f /home/yanville/.zshrc 0644 yanville users - -"
    "f /home/tvrz/.zshrc 0644 tvrz users - -"
  ];

  security.sudo.wheelNeedsPassword = false;

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      KbdInteractiveAuthentication = false;
      PasswordAuthentication = false;
      PermitRootLogin = "no";
      X11Forwarding = false;
    };
  };

  services.qemuGuest.enable = true;
  services.fstrim.enable = true;
  services.iperf3 = {
    enable = true;
    openFirewall = true;
  };

  environment.systemPackages = with pkgs; [
    curl
    fastfetch
    git
    htop
    iperf3
    mtr
    nano
    speedtest-cli
    vim
  ];

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = ["yanville"];
  };

  system.stateVersion = "26.11";
}
