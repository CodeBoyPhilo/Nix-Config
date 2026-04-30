{ den, ... }:
{
  den.aspects.a18p-mbn = {
    includes = [
      den.aspects.darwin-system
      den.aspects.darwin-apps
    ];
  };
}
