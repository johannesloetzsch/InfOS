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
              type = "EF02";  # for grub MBR
              size = "1M";
            };
            ESP = {  # EFI system partition
              type = "EF00";
              size = "1G";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "nofail" ];
                #mountOptions = [ "umask=0077" ] ++ [ "nofail" ];
              };
            };
            EXFAT = {  # ISOs, Win-Share
              size = "1G";
              content = {
                type = "filesystem";
                format = "exfat";
                mountpoint = "/mnt/exfat";
                mountOptions = [ "nofail" ];
                #mountOptions = [ "umask=0077" ] ++ [ "nofail" ];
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
