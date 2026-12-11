{
  networking = {
    useDHCP = false;
    useNetworkd = true;
    firewall.allowedUDPPorts = [5201];
    nameservers = [
      "1.1.1.1"
      "1.0.0.1"
    ];

    extraHosts = ''
      89.144.32.120 icho.wanivy.com icho
      2a07:54c1:c000:2137:89:144:32:120 icho.wanivy.com icho
    '';
  };

  systemd.network = {
    enable = true;

    networks."10-ens18" = {
      matchConfig = {
        Name = "ens18";
        MACAddress = "bc:24:11:90:20:78";
      };
      address = [
        "89.144.32.120/24"
        "2a07:54c1:c000:2137:89:144:32:120/44"
      ];
      routes = [
        {
          Gateway = "89.144.32.1";
        }
        {
          Destination = "::/0";
          Gateway = "2a07:54c1:c000::1";
        }
      ];
      networkConfig = {
        DHCP = "no";
        IPv6AcceptRA = false;
      };
      linkConfig.RequiredForOnline = "routable";
    };
  };
}
