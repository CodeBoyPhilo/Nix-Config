{ ... }:
{
  den.aspects.tidal.nixos = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.tidal-hifi ];
  };
}
