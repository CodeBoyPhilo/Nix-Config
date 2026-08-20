{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.opencode.darwin = { lib, ... }: {
    homebrew.brews = lib.mkBefore [ "opencode" ];
  };

  den.aspects.opencode.homeManager =
    { hostname, inputs, pkgs, ... }:
    if hostname == "lanix" then
      {
          imports = [ inputs.phira.homeManagerModules.default ];

          programs.opencode = {
            enable = true;
            tui.theme = "maple";
            settings = {
              "$schema" = "https://opencode.ai/config.json";
              default_agent = "plan";
              permission = {
                "*" = "allow";
                bash = "allow";
                edit = "allow";
              };
              mcp = {
                context7 = {
                  type = "remote";
                  url = "https://mcp.context7.com/mcp";
                };
                morph-mcp = {
                  type = "local";
                  command = [
                    "npx"
                    "-y"
                    "@morphllm/morphmcp"
                  ];
                  environment = {
                    "MORPH_API_KEY" = "{env:MORPH_API_KEY}";
                    "ENABLED_TOOLS" = "warpgrep_codebase_search";
                  };
                };
              };
            };
          };

          programs.phira = {
            enable = false;
          };

          home.packages = with pkgs; [
            opencode-desktop
            inputs.openplot.packages.${pkgs.stdenv.hostPlatform.system}.openplot
            inputs.openplot.packages.${pkgs.stdenv.hostPlatform.system}.openplot-desktop
          ];

          home.file = {
            ".config/opencode/plugins" = {
              source = resources + "/opencode/plugins";
              recursive = true;
            };
            ".config/opencode/themes/maple.json" = {
              source = resources + "/opencode/maple.json";
            };
          };
      }
    else if hostname == "lenix" then
      {
          programs.opencode = {
            enable = true;
            tui.theme = "catppuccin";
            settings = {
              permission = {
                "*" = "allow";
                bash = "ask";
                edit = "ask";
              };
            };
          };
      }
    else
      { };
}
