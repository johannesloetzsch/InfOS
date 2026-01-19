{
  boot.loader.grub = {
    extraEntries = ''
      menuentry "Scan ISOs" "/grub-iso-multiboot/boot/grub/script/autoiso.cfg" {
          savedefault
          set iso_dirs="/iso"
          export iso_dirs
          configfile "$2"
      }
    '';

    #extraFiles  ## TODO download iso-images
  };
}
