{ ... }:
{
  den.aspects.codex.homeManager = { hostname, ... }:
    if hostname == "lanix" then
      {
        programs.codex = {
          enable = true;
        };
      }
    else
      { };
}
