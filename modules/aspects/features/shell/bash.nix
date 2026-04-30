{ ... }:
{
  den.aspects.bash.homeManager =
    { config, pkgs, ... }:
    {
      programs.bash.enable = true;
    }
;
}
