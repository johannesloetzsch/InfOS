{ lib, ... }:

{
  time.timeZone = lib.mkDefault "Europe/Berlin";

  i18n.defaultLocale = lib.mkDefault "de_DE.UTF-8";

  services.xserver.xkb = {
    layout = lib.mkDefault "de";
    options = lib.mkDefault "eurosign:e,caps:escape";
  };

  console = {
    useXkbConfig = lib.mkDefault true;
    #keyMap = services.xserver.xkb.layout;
  };
}
