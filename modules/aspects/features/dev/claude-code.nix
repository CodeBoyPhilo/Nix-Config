{ ... }:
{
  den.aspects.claude-code.homeManager = { hostname, ... }:
    if hostname == "lanix" then
      {
        programs.claude-code = {
          enable = true;
        };
      }
    else
      { };
}
