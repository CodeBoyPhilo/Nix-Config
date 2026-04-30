{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.silicon.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ silicon ];
    home.file.".config/silicon/themes" = {
      source = resources + "/silicon/themes";
      recursive = true;
    };
  };
}
