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
              size = "20G";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "exfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ] ++ [ "nofail" ];
              };
            };
            luks = {
              size = "1G";
              content = {
                type = "luks";
                name = "crypted_vault";
                settings.allowDiscards = true;
                #passwordFile = "/tmp/secret.key";
                content = {
                  type = "filesystem";
                  format = "ext4";
                  #mountpoint = "/mnt/vault";
                };
              };
            };
            GENODE = {
              size = "1G";
              content = {
                type = "filesystem";
                format = "ext2";
              };
            };
            NIXOS = {
              size = "100%";
              content = {
                type = "filesystem";
                format = "ext2";
                mountpoint = "/";
                mountOptions = [ "noatime" "nodiratime" ]; # ++ [ "discard" "barrier=0" ];
              };
            };
          };
        };
      };
    };
  };
}
