## Attrset of all available modules (to be exposed by flake.nix).

{
  desktop-manager_mate = ./desktop/desktop-manager/mate;
  desktop_browser = ./desktop/browser;
  hardware_configuration = ./hardware/hardware-configuration.nix;
  hardware_fixes = ./hardware/fixes;
  hardware_usb_services = ./hardware/usb/services.nix;
  i18n = ./i18n;
  networking = ./networking;
  nix = ./nix;

  ## Schulstick
  dev = ./dev;
}
