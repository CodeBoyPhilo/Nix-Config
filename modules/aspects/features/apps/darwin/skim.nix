{ ... }:
{
  den.aspects.skim.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "skim" ];
  };

  den.aspects.skim.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ skimpdf ];
  };
}
