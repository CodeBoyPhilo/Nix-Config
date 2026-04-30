{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.aerospace.homeManager =
    { config, pkgs, ... }:
    {

      home.packages = with pkgs; [
        aerospace
      ];

      home.file = {
        ".config/aerospace/aerospace.toml" = {
          source = resources + "/aerospace/aerospace.toml";
        };
      };

    };
}
