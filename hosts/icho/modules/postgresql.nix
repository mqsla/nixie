{lib, ...}: {
  services.postgresql = {
    enable = false;
    settings.listen_addresses = lib.mkForce "127.0.0.1,172.18.0.1";
    authentication = lib.mkAfter ''
      host all all 172.18.0.0/16 scram-sha-256
    '';
  };
}
