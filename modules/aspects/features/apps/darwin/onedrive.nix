{ ... }:
{
  den.aspects.onedrive.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "onedrive" ];
  };
}
