{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.bat.homeManager = { hostname, ... }: {
    programs.bat = {
      enable = true;
      config.theme = if hostname == "lanix" then "rose-pine-moon" else "Maple";
      themes = {
        Maple.src = resources + "/bat/maple.tmTheme";
        rose-pine-moon.src = resources + "/bat/rose-pine-moon.tmTheme";
      };
    };
  };
}
