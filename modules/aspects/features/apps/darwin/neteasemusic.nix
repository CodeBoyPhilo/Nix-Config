{ ... }:
{
  den.aspects.neteasemusic.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "neteasemusic" ];
  };
}
