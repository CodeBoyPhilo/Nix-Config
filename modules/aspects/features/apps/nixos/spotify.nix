{ ... }:
{
  den.aspects.spotify.nixos = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.spotify ];
  };
}
