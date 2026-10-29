{ ... }:
{
  den.aspects.folia-spotify.homeManager =
    { inputs, hostname, ... }:
    if hostname == "lanix" then
      {
        imports = [ inputs.folia-spotify.homeManagerModules.default ];
        programs.folia-spotify.enable = true;
      }
    else
      { };
}
