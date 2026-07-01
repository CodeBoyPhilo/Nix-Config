{ ... }:
{
  den.aspects.herdr.homeManager =
    { inputs, hostname, pkgs, ... }:
    if hostname == "lanix" then
      {
        home.packages = [
          inputs.herdr.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
      }
    else
      { };
}
