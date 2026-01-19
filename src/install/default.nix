{ pkgs, ... }:

with pkgs;
pkgs.writeShellScriptBin "info-install" ''
  #!/usr/bin/env bash
  set -e -x

  function init {
    INIT=true  ## test if device is already formated

    if $INIT; then
      MODE="destroy,format,mount"
    else
      MODE="mount"
    fi

    ${disko}/bin/disko --mode $MODE --root-mountpoint $MOUNTPOINT disko.nix

    if $INIT; then
      mkdir $MOUNTPOINT/etc/
      cp -r . $MOUNTPOINT/etc/nixos  ## TODO support external flake
    fi
  }

  MOUNTPOINT="/mnt"
  HOSTNAME="infos"

  init

  ${nixos-install-tools}/bin/nixos-install --no-root-password --flake $MOUNTPOINT/etc/nixos#$HOSTNAME

  umount $MOUNTPOINT/boot $MOUNTPOINT
''
