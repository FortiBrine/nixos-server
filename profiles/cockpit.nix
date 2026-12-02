{ pkgs, ... }: {
  services.cockpit = {
    enable = true;
    openFirewall = false;
    plugins = [ pkgs.cockpit-podman ];
  };
}
