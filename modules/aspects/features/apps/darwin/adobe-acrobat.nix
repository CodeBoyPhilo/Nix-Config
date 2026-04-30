{ ... }:
{
  den.aspects."adobe-acrobat".darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "adobe-acrobat-reader" ];
  };
}
