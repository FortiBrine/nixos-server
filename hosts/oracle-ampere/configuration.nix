{ modulesPath, ... }: {
  imports = [
    (modulesPath + "/virtualisation/oci-image.nix")
    ../../users/fortibrine.nix
    ../../profiles/dhcp.nix
    ../../profiles/podman.nix
    ../../common/bundle.nix
  ];

  oci.efi = true;
  systemd.services.fetch-ssh-keys.enable = false;

  users.users.fortibrine.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINlpKA+eqQSDOE83Dbn0xzPaw4+0sDrbD7oWuvjMF/nb"
  ];
  networking.hostName = "oracle-ampere";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.11";
}
