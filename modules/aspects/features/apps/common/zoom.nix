{ ... }:
{
  den.aspects.zoom.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "zoom" ];
  };

  den.aspects.zoom.nixos = { lib, pkgs, ... }: {
    environment.systemPackages = [ pkgs.zoom-us ];
  };
}
