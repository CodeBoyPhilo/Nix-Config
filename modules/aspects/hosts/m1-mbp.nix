{ den, ... }:
{
  den.aspects.m1-mbp = {
    includes = [
      den.aspects.darwin-system
      den.aspects.darwin-apps
    ];
  };
}
