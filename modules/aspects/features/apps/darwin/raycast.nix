{ ... }:
{
  den.aspects.raycast.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "raycast" ];
  };
}
