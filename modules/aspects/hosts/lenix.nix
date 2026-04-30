{ den, ... }:
{
  den.aspects.lenix = {
    includes = [
      den.aspects.nixos-system
      den.aspects.nixos-desktop
      den.aspects.nixos-apps
    ];
  };
}
