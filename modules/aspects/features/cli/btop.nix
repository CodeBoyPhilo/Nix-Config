{ ... }:
{
  den.aspects.btop.homeManager = { pkgs, ... }: {
    stylix.targets.btop.enable = true;
    programs.btop = {
      enable = true;
      package = pkgs.btop-cuda;
      settings.vim_keys = true;
    };
  };
}
