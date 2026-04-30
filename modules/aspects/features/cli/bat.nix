{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.bat.homeManager = { ... }: {
    programs.bat = {
      enable = true;
      config.theme = "Maple";
      themes.Maple.src = resources + "/bat/maple.tmTheme";
    };
  };
}
