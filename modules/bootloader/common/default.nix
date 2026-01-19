{ lib, ... }:

{
  boot.loader.grub = {
    enable = true;

    efiSupport = true;
    efiInstallAsRemovable = true;

    configurationLimit = lib.mkDefault 10;

    extraEntriesBeforeNixOS = true;
    default = "saved";
  };
}
