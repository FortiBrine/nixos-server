{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    docker-compose
    docker-buildx
    podman-compose
  ];

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };
}
