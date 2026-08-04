{ ... }:
{
  den.aspects.jj.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [
      jujutsu
      jjui
    ];

    programs.jujutsu = {
      enable = true;
      settings = {
        user = {
          name = "Philo Wu";
          email = "philo.wu@codeboyphilo.ai";
        };

        git."private-commits" = ''files(root-glob:"docs/*/response.md")'';
      };
    };

    programs.zsh.shellAliases = {
      j = "jjui";
      jl = "jj log --no-pager";
      js = "jj st --no-pager";
    };

    programs.fish.shellAliases = {
      j = "jjui";
      jl = "jj log --no-pager";
      js = "jj st --no-pager";
    };
  };
}
