{ ... }:
{
  den.aspects.procs.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ procs ];
    programs.zsh.shellAliases.ps = "procs";
    programs.fish.shellAliases.ps = "procs";
  };
}
