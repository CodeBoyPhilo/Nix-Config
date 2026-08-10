{ ... }:
{
  den.aspects.witr.homeManager =
    {
      hostname,
      pkgs,
      ...
    }:
    if hostname == "lanix" then
      {
        home.packages = [ pkgs.witr ];
      }
    else
      { };
}
