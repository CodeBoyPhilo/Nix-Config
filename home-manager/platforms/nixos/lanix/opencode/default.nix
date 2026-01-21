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
      };

    };
  };
}
