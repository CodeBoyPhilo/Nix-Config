{ ... }:
{
  den.aspects.nixvim.homeManager =
    {
      config,
      lib,
      pkgs,
      my-nixvim-config,
      platform,
      ...
    }:
    let
      nvim = my-nixvim-config.packages.${platform}.default.extend {
        # Blink otherwise enables copilot-lua and its language server by default.
        plugins.blink-copilot.enable = lib.mkForce false;
      };
    in
    {
      home.packages = with pkgs; [
        lsof
        nvim
      ];

      # xdg-open's generic launcher ignores Terminal=true; start a terminal explicitly.
      xdg.desktopEntries.nvim = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        name = "Neovim";
        icon = "nvim";
        exec = "${lib.getExe config.programs.ghostty.package} --working-directory=. -e ${nvim}/bin/nvim -- %F";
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
