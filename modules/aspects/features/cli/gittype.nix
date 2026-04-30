{ ... }:
{
  den.aspects.gittype.homeManager = { inputs, pkgs, ... }: {
    home.packages = [ inputs.gittype.packages.${pkgs.stdenv.hostPlatform.system}.default ];
  };
}
