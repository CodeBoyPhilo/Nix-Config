{ ... }:
{
  den.aspects.duf.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ duf ];
    programs.zsh.shellAliases.df = "duf";
    programs.fish.shellAliases.df = "duf";
  };
}
