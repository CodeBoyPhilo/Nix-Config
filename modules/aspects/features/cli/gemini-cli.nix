{ ... }:
{
  den.aspects.gemini-cli.homeManager = { pkgs, ... }: {
    home.packages = (with pkgs; [ gemini-cli ]);
  };
}
