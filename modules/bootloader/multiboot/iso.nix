{ pkgs, ... }:

let
  grub-iso-multiboot = pkgs.fetchFromGitHub {
    owner = "mpolitzer";
    repo = "grub-iso-multiboot";
    rev = "cd01b5c066080ab821d50bfbd61a568f3dc2a68f";
    sha256 = "sha256-mF/i8VPbOsNE7Pqeq3esIAoTaumHbSPUa5twyrGOC0s=";
  };

  available_images = {
    "iso/nixos-25.11-minimal-x86_64-linux.iso" = builtins.fetchurl {
      #url = "https://channels.nixos.org/nixos-25.11/latest-nixos-minimal-x86_64-linux.iso";
      url = "https://releases.nixos.org/nixos/25.11/nixos-25.11.4270.77ef7a29d276/nixos-minimal-25.11.4270.77ef7a29d276-x86_64-linux.iso";
      sha256 = "1fsqn7mh98qrfml470bhc8na0mhw9jwcg4sfcqi6fcy8d81wfmy5";  ## nix-prefetch-url --type sha256 $URL
    };
  };

  images = {};  # available_images;
in
{
  boot.loader.grub = {
    extraEntries = ''
      menuentry "Scan ISOs" "/grub/autoiso.cfg" {
          savedefault
          set iso_dirs="/iso"
          export iso_dirs
          configfile "$2"
      }
    '';

    extraFiles = {
      "grub/autoiso.cfg" = "${grub-iso-multiboot}/boot/grub/script/autoiso.cfg";
    } // images;
  };
}
