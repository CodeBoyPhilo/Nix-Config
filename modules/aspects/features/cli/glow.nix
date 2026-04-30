{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.glow.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ glow ];
    home.file = {
      ".config/glow/glow.yml".source = resources + "/glow/glow.yml";
      ".config/glow/catppuccin-mocha.json".source = resources + "/glow/catppuccin-mocha.json";
    };
  };
}
