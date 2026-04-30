{ ... }:
{
  den.aspects.lsd.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ lsd ];

    programs.lsd = {
      enable = true;
      enableZshIntegration = true;
      enableFishIntegration = true;
      settings = {
        total-size = true;
        hyperlink = "auto";
      };
    };
  };
}
