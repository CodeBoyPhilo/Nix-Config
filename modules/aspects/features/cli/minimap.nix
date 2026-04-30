{ ... }:
{
  den.aspects.minimap.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ code-minimap ];
  };
}
