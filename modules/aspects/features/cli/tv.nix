{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.tv.homeManager =
    { hostname, pkgs, ... }:
    {
      programs.television = {
        enable = true;
        enableFishIntegration = true;
        settings = {
          ui = {
            theme = if hostname == "lanix" then "rose-pine-moon" else "maple";
            input_bar = {
              position = "bottom";
              prompt = "󰊠";
            };
            status_bar.hidden = true;
          };
          keybindings = {
            esc = "quit";
            ctrl-c = "quit";
            down = "select_next_entry";
            up = "select_prev_entry";
            enter = "confirm_selection";
          };
          shell_integration.channel_triggers = {
            alias = [
              "alias"
              "unalias"
            ];
            env = [
              "export"
              "unset"
            ];
            dirs = [
              "cd"
              "ls"
              "rmdir"
              "z"
            ];
            files = [
              "cat"
              "less"
              "head"
              "tail"
              "nvim"
              "nano"
              "bat"
              "cp"
              "mv"
              "rm"
              "touch"
              "chmod"
              "chown"
              "ln"
              "tar"
              "zip"
              "unzip"
              "gzip"
              "gunzip"
              "xz"
            ];
            git-repos = [
              "nvim"
            ];
          };
        };
        channels = import (resources + "/tv/channels") { inherit pkgs; };
      };

      home.file = {
        ".config/television/themes" = {
          source = resources + "/tv/themes";
          recursive = true;
        };
      };

      home.packages = [
        pkgs.nix-search-tv
      ];
    }
;
}
