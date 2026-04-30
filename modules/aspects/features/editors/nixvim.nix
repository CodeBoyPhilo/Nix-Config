{ ... }:
{
  den.aspects.nixvim.homeManager =
    {
      config,
      pkgs,
      my-nixvim-config,
      inputs,
      platform,
      ...
    }:

    {
      home.packages = with pkgs; [
        lsof
        my-nixvim-config.packages.${platform}.default
      ];
    }
;
}
