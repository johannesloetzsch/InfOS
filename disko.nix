let
  InfOS = builtins.fromJSON (builtins.readFile ./InfOS.json);
in
{
  disko.devices = {
    disk = {
      InfOS = {
        type = "disk";
        device = "${InfOS.device}";
        content = {
          type = "gpt";
          partitions = {
            BBP = {  # BIOS boot partition
              size = "1M";
              type = "EF02";  # for grub MBR
            };
            ESP = {  # EFI system partition + ISOs
              size = "1G";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ] ++ [ "nofail" ];
              };
            };
            NIXOS = {
              size = "10G";
              content = {
                type = "filesystem";
                format = "ext4";
                mountpoint = "/";
                mountOptions = [ "noatime" "nodiratime" "discard" "barrier=0" ];
              };
            };
            HOME = {
              size = "100%";
              content = {
                type = "filesystem";
                format = "ext4";
                mountpoint = "/home";
                mountOptions = [ "noatime" "nodiratime" "discard" "barrier=0" ];
              };
            };
          };
        };
      };
    };
  };
}
