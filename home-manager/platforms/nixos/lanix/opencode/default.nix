{ inputs, pkgs, ... }:
{
  imports = [ inputs.phira.homeManagerModules.default ];

  programs.opencode = {
    enable = true;
    settings = {
      "$schema" = "https://opencode.ai/config.json";
      default_agent = "plan";
      permission = {
        "*" = "allow";
        bash = "allow";
        edit = "allow";
      };
      theme = "maple";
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
      source = ./plugins;
      recursive = true;
    };
    ".config/opencode/themes/maple.json" = {
      source = ./maple.json;
    };
  };
}
