{ ... }:
{
  den.aspects.zellij.homeManager = { pkgs, ... }: {
    programs.zellij.enable = true;
    stylix.targets.zellij.enable = true;
  };
}
