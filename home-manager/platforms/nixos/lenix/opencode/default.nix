{ config, pkgs, ... }:
{
  programs.opencode = {
    enable = true;
    settings = {
      permission = {
        "*" = "allow";
        bash = "ask";
        edit = "ask";
      };
      theme = "catppuccin";
    };
  };
}
