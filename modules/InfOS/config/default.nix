{ lib, ... }:

with lib; with types;
{
  options.InfOS = {

    "devices" = mkOption {
      ## Optional for infos-init
      type = listOf str;
      example = [ "/dev/disk/by-id/usb-Intenso_Office_Line_*-0:0" ];
      description = "List of globs for block device that will be initialized and used as `InfOS.device`.";
    };

    "device" = mkOption {
      ## Required in disko.nix
      type = str;
      example = "/dev/disk/by-id/usb-Intenso_Office_Line_012345789ABCDEF-0:0";
      description = "Block device path to be used by the InfOS-System. It's recommended to specify the device via `/dev/disk/by-id/`.";
    };

    "luksPassphrase" = mkOption {
      ## Required for infos-init
      type = str;
      description = "The Passphrase used for encrypting luks-partitions (keyslot0).";
    };

    "hostName" = mkOption {
      ## Required in flake.nix
      type = str;
      default = "infos";
      description = "networking.hostName";
    };
    "system" = mkOption {
      ## Required in flake.nix
      type = str;
      default = "x86_64-linux";
      description = "architecture/platform";
    };

    "admin" = {
      ## Required in configuration.nix
      "userName" = mkOption {
        type = str;
        default = "admin";
        description = "Name of the primary user account (uid=1000). This user usually can become `root` using `sudo`.";
      };
      "initialPassword" = mkOption {
        type = str;
        description = "The password of the primary user after installation. It should be changed using `passwd`.";
      };
    };

  };
}
