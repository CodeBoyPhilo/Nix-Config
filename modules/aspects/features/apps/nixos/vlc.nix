{ ... }:
{
  den.aspects.vlc.nixos = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.vlc ];
  };
}
