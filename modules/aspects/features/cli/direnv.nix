{ ... }:
{
  den.aspects.direnv.homeManager = _: {
    programs.direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
      silent = true;
    };
  };
}
