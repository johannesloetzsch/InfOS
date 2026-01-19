## When the system is installed on a usb-flashdrive, we want prevent as many as possible write accesses.
##
## To test which processes cause disk-access, you can run:
## > sudo iotop --accumulated --processes

{
  ## Next to `jbd2`, `journald` is causing a majority of writes on a minimal setup.
  ## For Live-USB-Systems, "volatile" (in-memory only) storage is an appropriate tradeoff. However we lose debugging opportunities after reboot/crashes.
  services.journald.storage = "volatile";
}
