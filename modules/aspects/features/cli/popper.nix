{ ... }:
{
  den.aspects.popper.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ poppler-utils ];
  };
}
