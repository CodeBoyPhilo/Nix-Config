{ den, ... }:
{
  den.aspects.lanix = {
    includes = [
      den.aspects.nixos-system
      den.aspects.nixos-desktop
      den.aspects.nixos-apps
    ];
  };
}
