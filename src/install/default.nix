{ pkgs, ... }:

let
  jq = "${pkgs.jq}/bin/jq";
  disko = "${pkgs.disko}/bin/disko";
  nixos-install = "${pkgs.nixos-install-tools}/bin/nixos-install";
  tput = "${pkgs.ncurses}/bin/tput";
in
pkgs.writeShellScriptBin "info-install" ''
  #!/usr/bin/env bash
  set -e -x

  MOUNTPOINT="/mnt"
  #HOSTNAME="$(${jq} -r .hostName InfOS.json)"
  HOSTNAME="libretoy"

  function echo_color {
    ( set +x

      if [ $1 = "red" ]; then
        ${tput} setaf 1
      elif [ $1 = "green" ]; then
        ${tput} setaf 2
      elif [ $1 = "yellow" ]; then
        ${tput} setaf 3
      elif [ $1 = "blue" ]; then
        ${tput} setaf 4
      fi

      echo $2
      ${tput} sgr0  ## reset
    )
  }

  function luks-close {
    ## We ensure the device in /dev/mapper/ is not already used.
    ## Otherwise it might cause: "Buffer I/O error on dev dm-1, logical block 0, async page read"

    if [ -b /dev/mapper/crypted_vault ]; then
      cryptsetup luksClose crypted_vault  ## TODO device from config
    fi
  }

  function disko-mount {
    MODE=$1
    ${disko} --mode $MODE --root-mountpoint $MOUNTPOINT disko.nix && RESULT=0 || RESULT=1

    ## Failures are only tolerated for MODE "mount".
    if [ $RESULT -ne 0 ] && [ $MODE != 'mount' ]; then
      dmesg | tail
      echo_color red "Formating the device failed!"
      exit
    fi
  }

  function disko-format-mount {
    luks-close
    disko-mount 'mount'

    if [ $RESULT -ne 0 ]; then
      echo_color yellow "Attempt to mount failed."
      echo_color yellow "We assume the device should be partitioned:"

      ## Disko will ask the user for confirmation before destroying the existing data
      disko-mount 'destroy,format,mount'
    fi
  }

  function copy-flake {
    [ -d $MOUNTPOINT/etc/ ] || mkdir $MOUNTPOINT/etc/
    cp -r . $MOUNTPOINT/etc/nixos  ## TODO support external flake
  }


  ## Prepare the installation
  echo_color blue "Mount partitions:"
  disko-format-mount

  #echo_color blue "Copy flake:"
  #copy-flake

  ## Install or update
  echo_color blue "Install:"
  #time ${nixos-install} --no-root-password --flake $MOUNTPOINT/etc/nixos#$HOSTNAME
  time ${nixos-install} --no-root-password --flake .#$HOSTNAME

  umount $MOUNTPOINT/boot $MOUNTPOINT
  luks-close
  echo_color green "Done."
''
