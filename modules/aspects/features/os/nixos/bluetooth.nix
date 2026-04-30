{ ... }:
{
  den.aspects.bluetooth.nixos = _: {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
    };

    services.blueman.enable = true;
  };
}
