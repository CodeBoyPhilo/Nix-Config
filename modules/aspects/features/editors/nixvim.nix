{ ... }:
{
  den.aspects.nixvim.homeManager =
    {
      config,
      lib,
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

      xdg.mimeApps = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        enable = true;
        defaultApplications = {
          "text/plain" = [ "nvim.desktop" ];
          "text/markdown" = [ "nvim.desktop" ];
          "application/json" = [ "nvim.desktop" ];
        };
      };
    }
;
}
