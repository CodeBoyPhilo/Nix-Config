{ config, pkgs, ... }:
{
  programs.opencode = {
    enable = true;
    settings = {
      permission = {
        "*" = "allow";
        bash = "allow";
        edit = "ask";
      };
      theme = "catppuccin";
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

  home.file = {
    ".config/opencode/plugins" = {
      source = ./plugins;
      recursive = true;
    };
  };
}
