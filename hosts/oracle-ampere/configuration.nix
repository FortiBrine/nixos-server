{ lib, modulesPath, ... }: {
  imports = [
    (modulesPath + "/virtualisation/oci-image.nix")
    ./wireguard.nix
    ../../users/fortibrine.nix
    ../../profiles/dhcp.nix
    ../../profiles/netbird.nix
    ../../profiles/podman.nix
    ../../common/bundle.nix
  ];

  oci.efi = true;
  systemd.services.fetch-ssh-keys.enable = false;

  users.users.fortibrine.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINlpKA+eqQSDOE83Dbn0xzPaw4+0sDrbD7oWuvjMF/nb"
  ];
  networking.hostName = "oracle-ampere";
  systemd.network.networks."40-enp0s6" = {
    matchConfig.Name = "enp0s6";
    linkConfig.MTUBytes = 9000;
    DHCP = "yes";
    dhcpV6Config.WithoutRA = "solicit";
    networkConfig = {
      # Keep learning the IPv6 default route while forwarding.
      IPv6AcceptRA = true;
      IPv6PrivacyExtensions = "kernel";
    };
  };

  networking.firewall.enable = lib.mkForce false;
  networking.nftables = {
    enable = true;
    rulesetFile = ./firewall.nft;
    flushRuleset = false;
    extraDeletions = ''
      table inet guard
      delete table inet guard
      table inet nat
      delete table inet nat
    '';
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.11";
}
