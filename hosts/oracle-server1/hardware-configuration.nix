{ lib, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/profiles/qemu-guest.nix")
    ];

  boot.initrd.availableKernelModules = [ "ata_piix" "uhci_hcd" "sd_mod" "ahci" ];
  boot.kernelModules = [ "kvm-amd" ];

  zramSwap = {
    enable = true;
    memoryPercent = 50;
    priority = 5;
  };

  swapDevices = [
    {
      device = "/swapfile";
      size = 2048;
      priority = 0;
    }
  ];

  boot.kernel.sysctl = {
    "vm.swappiness" = 180;
    "vm.watermark_boost_factor" = 0;
    "vm.watermark_scale_factor" = 125;
    "vm.page-cluster" = 0;
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
