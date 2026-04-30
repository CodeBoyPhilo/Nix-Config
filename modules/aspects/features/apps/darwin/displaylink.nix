{ ... }:
{
  den.aspects.displaylink.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "displaylink" ];
  };
}
