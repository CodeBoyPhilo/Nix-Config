{ ... }:
{
  den.aspects.obsidian.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "obsidian" ];
  };

  den.aspects.obsidian.nixos = { lib, pkgs, ... }: {
    environment.systemPackages = [ pkgs.obsidian ];
  };
}
