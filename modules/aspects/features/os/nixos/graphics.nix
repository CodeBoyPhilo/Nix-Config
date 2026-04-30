{ ... }:
{
  den.aspects.nixos-graphics.nixos =
    { config, hostname, ... }:
    if hostname == "lanix" then
      {
        hardware.graphics.enable = true;
        services.xserver.videoDrivers = [ "nvidia" ];
        hardware.nvidia = {
          modesetting.enable = true;
          powerManagement.enable = false;
          powerManagement.finegrained = false;
          open = true;
          nvidiaSettings = true;
          package = config.boot.kernelPackages.nvidiaPackages.stable;
        };
      }
    else if hostname == "lenix" then
      {
        hardware.graphics.enable = true;
      }
    else
      { };
}
