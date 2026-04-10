{ pkgs-latest, ... }:
{
  home.packages = with pkgs-latest; [
    pi-coding-agent
  ];
}
