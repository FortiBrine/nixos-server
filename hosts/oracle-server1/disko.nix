{
  disko.devices.disk.main = {
    type = "disk";
    device = "/dev/sda";
    imageSize = "50G";

    content = {
      type = "gpt";

      # Match the existing Oracle disk's partition numbers and GPT labels.
      partitions = {
        esp = {
          label = "ESP";
          type = "EF00";
          priority = 1;
          start = "16384s";
          end = "526335s";
          content = {
            type = "filesystem";
            format = "vfat";
            extraArgs = [ "-n" "ESP" ];
          };
        };

        bios = {
          label = "no-fs";
          type = "EF02";
          priority = 2;
          start = "34s";
          end = "2047s";
        };

        root = {
          label = "primary";
          start = "526336s";
          size = "100%";
          content = {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/";
          };
        };
      };
    };
  };
}
