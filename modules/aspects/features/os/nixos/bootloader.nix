{ ... }:
{
  den.aspects.bootloader.nixos =
    { hostname, ... }:
    if hostname == "lanix" then
      {
        boot.loader.systemd-boot.enable = false;
        boot.loader.grub = {
          enable = true;
          efiSupport = true;
          device = "nodev";
          useOSProber = true;
        };
        boot.loader.efi.canTouchEfiVariables = true;
      }
    else if hostname == "lenix" then
      {
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
      }
    else
      { };
}
