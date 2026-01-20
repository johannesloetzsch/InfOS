{ pkgs, ... }:

with pkgs;
pkgs.writeShellScriptBin "info-install" ''
  #!/usr/bin/env bash
  set -e -x

  function init {
    INIT=false  ## test if device is already formated

    if $INIT; then
      MODE="destroy,format,mount"
    else
      MODE="mount"
    fi

    ${disko}/bin/disko --mode $MODE --root-mountpoint $MOUNTPOINT disko.nix

    [ -d $MOUNTPOINT/etc/ ] || mkdir $MOUNTPOINT/etc/
    cp -r . $MOUNTPOINT/etc/nixos  ## TODO support external flake
  }

  MOUNTPOINT="/mnt"
  HOSTNAME="infos"

  init

  ${nixos-install-tools}/bin/nixos-install --no-root-password --flake $MOUNTPOINT/etc/nixos#$HOSTNAME

  umount $MOUNTPOINT/boot $MOUNTPOINT
''
