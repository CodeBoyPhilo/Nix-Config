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

      # xdg-open's generic launcher ignores Terminal=true; start a terminal explicitly.
      xdg.desktopEntries.nvim = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        name = "Neovim";
        icon = "nvim";
        exec = "${lib.getExe config.programs.ghostty.package} --working-directory=. -e ${my-nixvim-config.packages.${platform}.default}/bin/nvim -- %F";
        terminal = false;
        categories = [ "Utility" "TextEditor" ];
        mimeType = [ "text/plain" "text/markdown" "application/json" ];
      };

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
