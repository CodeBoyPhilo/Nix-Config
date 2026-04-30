{ ... }:
{
  den.aspects."clash-verge".darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "clash-verge-rev" ];
  };
}
