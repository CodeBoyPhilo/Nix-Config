{ ... }:
{
  den.aspects.betterdisplay.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "betterdisplay" ];
  };
}
