{ ... }:
{
  den.aspects.discord.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "discord" ];
  };
}
