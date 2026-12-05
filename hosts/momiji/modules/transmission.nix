{pkgs, ...}: {
  services.transmission = {
    enable = true;
    settings = {
      dht-enabled = false;
      lpd-enabled = false;
      pex-enabled = false;
      port-forwarding-enabled = false;
      seed-ratio-limit = 0;
      seed-ratio-limited = true;
      utp-enabled = false;
    };
  };

  users.groups.transmission = {};
  users.users.yanville.extraGroups = ["transmission"];

  environment.systemPackages = with pkgs; [fragments];
}
