{ ... }:
{
  den.aspects.outlook.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "microsoft-outlook" ];
  };
}
