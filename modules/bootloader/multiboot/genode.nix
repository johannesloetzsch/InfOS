{
  boot.loader.grub = {
    extraEntries = ''
      menuentry "Genode (sculpt_25_10_multi_kernel.img)" {
          savedefault
          loopback loop /iso/sculpt_25_10_multi_kernel.img
          insmod linux
          set root=(loop,gpt3)
          configfile /boot/grub/grub.cfg
      }
    '';

    #extraFiles  ## TODO download iso-images
  };
}
