{ ... }:
{
  den.aspects.orbstack.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "orbstack" ];
  };
}
