{ pkgs, ... }: {
  users.users.fortibrine = {
    isNormalUser = true;
    linger = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.fish;
  };
}
