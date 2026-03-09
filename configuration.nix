# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  networking.hostName = "infos-nixos";

  users.users."${config.InfOS.admin.userName}" = {
    isNormalUser = true;
    initialPassword = config.InfOS.admin.initialPassword;
    extraGroups = [ "wheel" "networkmanager" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
    ];
  };

  environment.systemPackages = with pkgs; [
    vim git
    atop btop iotop htop
    tmux

    #chromium
  ];

  system.stateVersion = "25.11";
}

