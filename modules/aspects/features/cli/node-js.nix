{ ... }:
{
  den.aspects.node-js.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ nodejs_24 ];
  };
}
