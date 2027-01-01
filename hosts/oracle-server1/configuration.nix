{ modulesPath, ... }: {
  imports = [
    (modulesPath + "/virtualisation/oci-image.nix")
    ../../users/fortibrine.nix
    ../../profiles/dhcp.nix
    ../../profiles/podman.nix
    ../../apps/vaultwarden.nix
    ../../common/bundle.nix
  ];

  oci.efi = true;
  systemd.services.fetch-ssh-keys.enable = false;

  age.identityPaths = [
    "/etc/age/identity"
    "/etc/ssh/ssh_host_ed25519_key"
  ];

  boot.loader.timeout = 0;

  users.users.fortibrine.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBV2ailVvedVmhruVPFUCSa+ZETM4GzZJV+tVwwMpNN8 fortibrine@opensuse"
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVA5cUaSmjEEkGpcrKsbuzSFR6x2mHKzTkOr39P6NgPgOE6PoaIj4sRjYg7JPsRX9yPaXHQb2w8tPKOfV18PMxoz8gELMXbsIj6ltnSHS8SUlPYP2xDaP1NieZnhR5rsgbUrI9JPMXUO7TK+pr0E3GE8NhvHzjbO5cEOW+LBeyCacnHvfigtNx7Edio3x9HDBzLRj8dlD1khkRRXx5Mmtq0C1j4etbFAaWvQI92xSYcGx/+lmhYd0eDnPRTa8LxRm7n4RXzZr6ruFdwinpQgpAbelBm+WOfpddVTwWD6GqxM4Fx5dxRKrevDrX8S2wQk6FHI+NqYsxRGk+lqYlO0jtXkBVY30hRa1gtQGz2O9WshyHU4y225cgehKF0eWA6qXBqbJJe3ODhINuVJUZ2HGcOxLJa8RYibA4YHdiO/xYiTuNlBJ7YzNWNmHku398eTM/4kyx8cdGSLXHi+uDIaEffERBZU7iM9xxLkpADSMXKgHLvOPUWLaDjQm4BlFPxyCfAAJIi2o6+iJ83ojuiAdMppOb3mFpPfHr3uM4AlL4gD7Y2QHv7OVcVArNuozt6N2kFgTcV13vggX+lTXl7T+UixK5wdzonfGQjfGm4VxOGWIoaqrpRbVwpBAeYkFa7xuiOLeS6xqukFxx2BxtcqrkylA/AxW/bSaQF5S9yScHQj5BdMvbuRxnBUJZZkzHYlniHdjKie2wyAawWCPWk36dTt4gRGrvW/ktPkcLD89bzJF+ij6hT7QYbVefkMpx2wHwAzNOgErBAjvGYpsjM1fSNjA/no/ebdVEQKXRvgra9cAhQKrmV5G3dTLa/sfUK6PIwGEg8U+XV31TMJE5aPOkQlmkOzDuRgHzH2OroEsh3jMDKCd8P/4pRdFZDpyodSwE/ckrnABKNQq/Hm2yEWh6dYJXTmoOJc1nuIHrxyYmDz/6j/EqVebxlpArVDB80ivy544wlDhc2VOZScfsAQAmf1kQJUUPwdgv52AZ8X6kSPWYVurqwNC9G8a6dhLGtake+2Dd4YCfEkn22stCXQaqEbmNfIsEqMKnUFayAsD2xyzA380+duUKeL8hbnS5DdZR54MmVZHVvv9yCFWVdaRPuYSFLX5gzx+BemOXbHGWSpm89lK8brJflfL0yYKP3TWM4KE6MqARfxPtQUAtE5LpPPd0Y2xvPMK8I2SbsoCKDVRA4Al0i5J/TI6Ey4t9qq4xPeUOwDFDP3Gz3Ga4bcGeoNTyNtTS4GRkJZAhqNZbgEcpdBsezB2cyfO33C7K421Zl7ENLeuY3N9uiht7kJ7srNuLbCmiAVMp4RJm7yFa/j2lTWQ4NpI3SlTciKMhq2z4votwuy/1FRgvJYroG69qFP4EvGuLqyByJMM7VHtn1N6l5NSztUoPm14M+ugYV3BoQ73861cCSisnPFmgQZnjib+c8npglKWDY2a8g8JLpsM2SRoH3a44XS518a5uI+t4uwgIVj0M7DW8xk6BZkvVS2WHiRUT2ZosFpxQQ4RRqx5CkzsYg34N4kvZ8osntyRfUvBPJdM+14IPlkigj1f3AxiIp5Wda/K+319r+kovh6me1KnjLrOqR+RH5LgJWRcsQNBnKM5ML6JnDurRsz5iAb6csj95DBVOSYhYP/PLAXOaq+UI6NxP76WKytAhQ0ERgX8QDHIBHZdXppZvNdNsBUuU33zxvO6zrAdFVNejtGR46ASWTt3YsDAd5Zb3zsvwrksmxpAS21Mp1VdUeg9k0y3F6nDafWIyykF5at56r8JGExItOADEDq+1JlqLUKzVm"
  ];
  networking.hostName = "oracle-server1";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.05";

}
