## Attrset of all available modules (to be exposed by flake.nix).

{
  bootloader_common = ./common;
  bootloader_iso = ./multiboot/iso.nix;
  #bootloader_genode = ./multiboot/genode.nix;
}
