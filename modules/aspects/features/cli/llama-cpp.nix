{ ... }:
{
  den.aspects.llama-cpp.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ llama-cpp ];
  };
}
