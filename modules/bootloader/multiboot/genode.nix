{
  boot.loader.grub = {
    extraEntries = ''
      menuentry "Genode (sculpt_25_10_multi_kernel.img)" {
          savedefault
          root=(hd0,gpt2)
          loopback loop /iso/sculpt_25_10_multi_kernel.img
          insmod linux
          set root=(loop,gpt3)
          configfile /boot/grub/grub.cfg
      }
    '';

    extraFiles = {
      "iso/sculpt_25_10_multi_kernel.img" = builtins.fetchurl {
        url = "https://depot.genode.org/alex-ab/images/sculpt_25_10_multi_kernel.img";
        sha256 = "8f2ff71e94b920c0419eaa1d6e27409a5359262c193fc59221ca732eb027438a";
      };
    };

    #extraInstallCommands  ## TODO set fs label to GENODE*
  };
}
