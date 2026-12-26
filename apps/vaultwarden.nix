{ config, ... }: {
  users.users.vaultwarden = {
    isNormalUser = true;
    home = "/var/lib/vaultwarden";
    linger = true;
  };

  age.secrets.cloudflared-vaultwarden = {
    file = ../secrets/cloudflared-vaultwarden.age;
    owner = "vaultwarden";
    mode = "0400";
  };

  virtualisation.oci-containers.backend = "podman";
  virtualisation.oci-containers.containers = {
    vaultwarden = {
      podman.user = "vaultwarden";
      image = "docker.io/vaultwarden/server:1.38.0-alpine@sha256:2a74f1a9c84a5c51a516e506628b0ceadc4b86d59612857a724f4a0f91aa9707";
      environment = {
        DOMAIN = "https://vwbw.fortibrine.me";
        SIGNUPS_ALLOWED = "false";
        ROCKET_LOG = "critical";
      };
      volumes = [ "vaultwarden-data:/data" ];
    };
    cloudflared = {
      podman.user = "vaultwarden";
      image = "docker.io/cloudflare/cloudflared:2026.12.2@sha256:1984c699f48667554b8249e4f4953bf3d217ec20a9f6974a3770fb79712087e4";
      cmd = [ "tunnel" "--no-autoupdate" "run" ];
      environmentFiles = [ config.age.secrets.cloudflared-vaultwarden.path ];
      extraOptions = [ "--network=container:vaultwarden" ];
      dependsOn = [ "vaultwarden" ];
    };
  };
}
