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

  age.identityPaths = [
    "/etc/age/identity"
    "/etc/ssh/ssh_host_ed25519_key"
  ];

  users.users.fortibrine.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINlpKA+eqQSDOE83Dbn0xzPaw4+0sDrbD7oWuvjMF/nb"
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAN/kaf3lZhI+9zwJfcYCbf4T8kx5Jsj9PEXH6r1iNLlcCG+h1WZBbbQJVgmgE5zS6ZOOFsRD6dqAvHJYx41IRCwST0kq0iH38C2LwVJldZsNfDgMqN//5UYQTT7dZ40n+LczzaVrw9REyqX6V5Hkuu76UctxyrFlW6u/Z5WXjYKtz6VoBwWbfGOgtnM6uguf8vt05XiBHFl5c2ArTOsy2STe74Fb3mXdG4Y+CBbfqnaQEH9aFJzoXGgfGoO/q0hTNj2HTOx92fioPTDcKatAoReG2iSWKR929EX4OPFXyUGtvVhrnv/b3ij3NFxNgBuYAdJumRiTVB1ML8/Elc2R4cRaZ/K9nkoHolEsKijhc5qVixRjjmj1Hi4GEQtWSBKxavHFO+JcN3ZYZnha1vL0DtEK15wxXPIIRXcVZ6dd6HVv1jzcjXuKApGqquuELhFUUgEIV/J6cs2jkR4IQq480hDonGjCv5UvESogqC7glSoy0ctqwyHwqcMSYX0DccrX0eufAkbScD/hqYgRk8JkX/C/8VNCNIpLvNx1I4FHb0muoFXl09MLQjxRNFEczFHdI2NT3Uu3tHLRUexfzemETPHfWojXIJOCt6JLqPLtI/1D8BJDRL5zFEVBMVCrgd78SLvpzcrAOQVu4HEesXtnAB3wTlZm8AQ0Tlw9b7yfEJUbpVrXSYSVZgY/usr25HLUTOvL/jHCO+oEK/TKpGi8pFWO4qfAMFdE1fEzJUP/4znZnyRLraHmLJF40Owo16d/BvaLVXUV2wtENiLTF0VnprEVulBnvaxlBRQwgJMl5d9/v70b5XEpBSz3o7Qy2msggAiGD9S5T3K9gXifkDnLLZkDtzSA+zOQpzEPdDj85PcQe/dsHd6kTM+XxMQTBINrQXe1/CQ/fxX7cJznxyCE0c8jL4PN32+NdltOq+m06iiJ4a24G0poAb3jPe0b+k1VeC+Zhf/aPAtyWz6X1Fa6N6Fd0K7I1fdg2XVi/ga0Aog1scSuR8Agh5YUBiLziXMc4FHqaF3JKZGU/W/tHnDrGT1U6HwZqRKXeNMqhDR0vRXuhCrqkTJxjQJ8tBuMLc38AzZgh6af18HzbMjaoA8J+/WM+MePxPHEEgoqS4QaZSg2CVOhFnx788ZVUlV/c7F4I0HAOGqCnDBl14IdqK3LxBIvEmirh9nWe5rhkzNwxn6S0y/jSJxmEgwvLHSbWXWN4oTGOpCqLZRg77ueGGHDR+BaylWzv/nJNrMMGS/D8MOYh1scPjkOhxvJX+Mm1SbZEK67lZCiYSAVXda4P2BZrd3jQBbKTeBh7ZMsD9z0rMWxU2BBwvZkeBPU1iuZaO9aAfxR6DZtdXWw0/xIyxTBUTCO9UKB6hJCVQrY53K7nfnRlA1zmM9SKV9THrmaGnvE6dfVmyRlCscTLTx4rNkuD33c66JTXB3lw1sclNMJU23n6GIpfsXcELN33EhyM3poVdd9WfdOpF/yD+BMP8WwwqqhzoW4+jVEBF2MMXjgYBaouRMLVta2+QoCTugSN4ygO4Cg1hDISgovSSv2nrNcWoXgf5IzSxJCgnWidmeGiuz/eqIGgPNNSWcIE6JK3c+hIr9Cv0wa8IATNhMkOLJcKnGeo/QGwK24AdjkNfRNMV8eZ+jATkDxZzyQddZNJogKoAAY7/IjpYX02iWWe5oyOlmIq1YeYPKlbBXL13TPYqkbJc93ZyR66uY6K2toaanNlW5GkdYGj3gJXrD7rCHkhU3OKrJglCIKVLnnKOmbBfIwDxC3dzZ2NCZ0xmFntUXwr"
  ];
  networking.hostName = "oracle-ampere";
  systemd.network.networks."99-ethernet-default-dhcp" = {
    linkConfig.MTUBytes = 9000;
    networkConfig.IPv6AcceptRA = true;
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
