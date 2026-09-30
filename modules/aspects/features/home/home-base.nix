{ ... }:
{
  den.aspects.home-base.homeManager =
    { inputs, pkgs, lib, stateVersion, username, platform, hostname, ... }:
    {
      imports = [
        inputs.nix-colors.homeManagerModules.default
      ];

      home = {
        inherit stateVersion;
        inherit username;
        homeDirectory = if (builtins.match ".*-darwin" platform != null) then "/Users/${username}" else "/home/${username}";

        sessionPath = [
          "$HOME/.local/bin"
          "$HOME/Templates/opencode"
        ];

        sessionVariables = lib.mkMerge [
          {
            EDITOR = "nvim";
            NH_FLAKE = "$HOME/nix-config";
          }
          (lib.mkIf (builtins.match ".*-linux" platform != null) {
            NIXOS_OZONE_WL = 1;
          })
        ];
      };

      home.file = lib.mkIf (builtins.match ".*-darwin" platform != null) {
        ".hushlogin".text = "";
      };

      # Preserve lanix's existing desktop associations alongside editor defaults.
      xdg.mimeApps = lib.mkIf (hostname == "lanix") {
        enable = true;
        associations.added = {
          "image/png" = [ "satty-2.desktop" ];
          "x-scheme-handler/mailto" = [ "userapp-Thunderbird-6RB372.desktop" ];
          "x-scheme-handler/mid" = [ "userapp-Thunderbird-6RB372.desktop" ];
          "x-scheme-handler/http" = [ "zen.desktop" "firefox.desktop" ];
          "x-scheme-handler/https" = [ "zen.desktop" "firefox.desktop" ];
          "x-scheme-handler/chrome" = [ "zen.desktop" "firefox.desktop" ];
          "text/html" = [ "firefox.desktop" "zen.desktop" ];
          "application/x-extension-htm" = [ "firefox.desktop" "zen.desktop" ];
          "application/x-extension-html" = [ "firefox.desktop" "zen.desktop" ];
          "application/x-extension-shtml" = [ "firefox.desktop" "zen.desktop" ];
          "application/xhtml+xml" = [ "firefox.desktop" "zen.desktop" ];
          "application/x-extension-xhtml" = [ "firefox.desktop" "zen.desktop" ];
          "application/x-extension-xht" = [ "firefox.desktop" "zen.desktop" ];
        };
        defaultApplications = {
          "image/png" = [ "satty-2.desktop" ];
          "message/rfc822" = [ "userapp-Thunderbird-6RB372.desktop" ];
          "x-scheme-handler/mailto" = [ "userapp-Thunderbird-6RB372.desktop" ];
          "x-scheme-handler/mid" = [ "userapp-Thunderbird-6RB372.desktop" ];
          "x-scheme-handler/tidal" = [ "tidal-hifi.desktop" ];
          "x-scheme-handler/http" = [ "zen.desktop" ];
          "x-scheme-handler/https" = [ "zen.desktop" ];
          "x-scheme-handler/chrome" = [ "zen.desktop" ];
          "text/html" = [ "zen.desktop" ];
          "application/x-extension-htm" = [ "zen.desktop" ];
          "application/x-extension-html" = [ "zen.desktop" ];
          "application/x-extension-shtml" = [ "zen.desktop" ];
          "application/xhtml+xml" = [ "zen.desktop" ];
          "application/x-extension-xhtml" = [ "zen.desktop" ];
          "application/x-extension-xht" = [ "zen.desktop" ];
          "x-scheme-handler/claude-cli" = [ "claude-code-url-handler.desktop" ];
          "x-scheme-handler/claude" = [ "claude-desktop.desktop" ];
          "x-scheme-handler/codex" = [ "chatgpt.desktop" ];
        };
      };

      programs.home-manager.enable = true;

      fonts.fontconfig.enable = true;

      news.display = "silent";
    };
}
