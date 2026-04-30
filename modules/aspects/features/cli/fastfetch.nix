{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.fastfetch.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ fastfetch ];
    programs.fastfetch = {
      enable = true;
      package = pkgs.fastfetch;
      settings = {
        logo = {
          source = resources + "/fastfetch/cat.txt";
          padding = {
            right = 7;
            top = 0;
          };
        };
        modules = [
          "title"
          "os"
          "wm"
          "editor"
          "terminal"
          "cpu"
          "gpu"
          "memory"
          "battery"
        ];
      };
    };
  };
}
