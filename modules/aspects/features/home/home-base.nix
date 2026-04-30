{ ... }:
{
  den.aspects.home-base.homeManager =
    { inputs, pkgs, lib, stateVersion, username, platform, ... }:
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

      programs.home-manager.enable = true;

      fonts.fontconfig.enable = true;

      news.display = "silent";
    };
}
