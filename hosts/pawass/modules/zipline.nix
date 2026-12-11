{
  config,
  pkgs,
  lib,
  ...
}: let
  secretsFile = "/var/lib/zipline/secrets.env";
in {
  services.zipline = {
    enable = true;
    package = pkgs.unstable.zipline;
    database.createLocally = true;
    environmentFiles = [secretsFile];

    settings = {
      CORE_HOSTNAME = "127.0.0.1";
      CORE_PORT = 3000;
      CORE_TRUST_PROXY = "true";
      CORE_TRUSTED_PROXIES = "127.0.0.1,::1";
      CORE_RETURN_HTTPS_URLS = "true";
      CORE_DEFAULT_DOMAIN = "elimy.taiwan1989.xyz";
    };
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/zipline 0700 root root -"
  ];
}
