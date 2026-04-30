{ ... }:
{
  den.aspects.zotero.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "zotero" ];
  };

  den.aspects.zotero.nixos = { lib, pkgs, ... }: {
    environment.systemPackages = [ pkgs.zotero ];
  };
}
