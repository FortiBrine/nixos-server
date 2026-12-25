{ config, ... }: {
  age.secrets = {
    wireguard-server-private-key = {
      file = ../../secrets/oracle-ampere/wireguard-server-private-key.age;
      mode = "0400";
    };

    wireguard-client-client1-psk = {
      file = ../../secrets/oracle-ampere/wireguard-client-client1-psk.age;
      mode = "0400";
    };

    wireguard-client-client2-psk = {
      file = ../../secrets/oracle-ampere/wireguard-client-client2-psk.age;
      mode = "0400";
    };
  };

  networking.wireguard = {
    useNetworkd = true;

    interfaces.wg0 = {
      ips = [
        "10.8.0.1/24"
        "fd42:8:8::1/64"
      ];

      mtu = 1320;
      listenPort = 51820;
      privateKeyFile = config.age.secrets.wireguard-server-private-key.path;

      peers = [
        {
          name = "client1";
          publicKey = "mtBejb5hR2y7FN9te9OEM6wpczK69pXu8f3NelCQxlY=";
          presharedKeyFile = config.age.secrets.wireguard-client-client1-psk.path;
          allowedIPs = [
            "10.8.0.2/32"
            "fd42:8:8::2/128"
          ];
        }
        {
          name = "client2";
          publicKey = "F7uo3bKw6aD4xrnW6PL5uUFa4xVhC3UQp2o7DdQKyQM=";
          presharedKeyFile = config.age.secrets.wireguard-client-client2-psk.path;
          allowedIPs = [
            "10.8.0.3/32"
            "fd42:8:8::3/128"
          ];
        }
      ];
    };
  };

  boot.kernel.sysctl = {
    "net.ipv4.ip_forward" = 1;
    "net.ipv6.conf.all.forwarding" = 1;
  };

  systemd.network.networks = {
    "40-wg0".linkConfig.RequiredForOnline = false;
    # Keep learning the uplink's IPv6 default route while forwarding.
    "99-ethernet-default-dhcp".networkConfig.IPv6AcceptRA = true;
  };
}
