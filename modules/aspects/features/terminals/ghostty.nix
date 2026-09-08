{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.ghostty.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "ghostty" ];
  };

  den.aspects.ghostty.homeManager =
    { config, hostname, pkgs, platform, ... }:
    if (builtins.match ".*-darwin" platform != null) then
      {
        # use home-manager to manage config, but install using homebrew in nix-darwin
        # because nixpkgs marks it broken on Darwin.
        home.sessionPath = [
          "/Applications/Ghostty.app/Contents/MacOS"
        ];

        home.file = {
          ".config/ghostty/config.ghostty" = {
            source = resources + "/ghostty/macos/config";
          };
          ".config/ghostty/themes" = {
            source = resources + "/ghostty/macos/themes";
            recursive = true;
          };
        };
      }
    else if (builtins.match ".*-linux" platform != null) then
      let
        colors = config.lib.stylix.colors.withHashtag;
        isLanix = hostname == "lanix";
      in
      {
        home.packages = with pkgs; [ ghostty ];

        programs.ghostty = {
          enable = true;
          enableZshIntegration = true;
          enableFishIntegration = true;
          clearDefaultKeybinds = true;
          settings = {
            font-family = "Maple Mono NF CN";
            font-size = if isLanix then 18 else 13;
            background-opacity = 0.8;
            background-blur = 64;
            theme = if isLanix then "rose-pine-moon" else "custom";
            cursor-style = "block";
            cursor-style-blink = false;
            custom-shader = "~/.config/ghostty/shaders/cursor_warp.glsl";
            mouse-hide-while-typing = true;
            window-padding-x = 14;
            window-padding-y = 10;
            window-padding-color = "extend";
            window-decoration = "none";
            shell-integration-features = "sudo";
            keybind =
              (if isLanix then [
                # Misc
                "ctrl+shift+,=reload_config"
              ] else [ ]) ++ [
                # Copy and Paste
                "ctrl+shift+c=copy_to_clipboard"
                "ctrl+shift+v=paste_from_clipboard"
                # Zoom in / out
                "ctrl+shift+plus=increase_font_size:1"
                "ctrl+shift+minus=decrease_font_size:1"
                "ctrl+zero=reset_font_size"
              ];
          };
          themes = {
            rose-pine-moon = {
              background = "#232136";
              foreground = "#e0def4";
              cursor-color = "#e0def4";
              cursor-text = "#232136";
              selection-background = "#44415a";
              selection-foreground = "#e0def4";
              palette = [
                "0=#393552"
                "1=#eb6f92"
                "2=#3e8fb0"
                "3=#f6c177"
                "4=#9ccfd8"
                "5=#c4a7e7"
                "6=#ea9a97"
                "7=#e0def4"
                "8=#6e6a86"
                "9=#eb6f92"
                "10=#3e8fb0"
                "11=#f6c177"
                "12=#9ccfd8"
                "13=#c4a7e7"
                "14=#ea9a97"
                "15=#e0def4"
              ];
            };
            custom =
              if isLanix then
                {
                  background = "#1e1e1f";
                  foreground = "#cbd5e1";
                  cursor-color = "#cbd5e1";
                  selection-background = "#cbd5e1";
                  selection-foreground = "#1e1e1f";
                  palette = [
                    "8=#666666"
                    "12=#a8e0ff"
                    "14=#bafffe"
                    "10=#bdf8c7"
                    "13=#ebe5ff"
                    "9=#ffc4c4"
                    "15=#ffffff"
                    "11=#ffe8b9"
                    "0=#333333"
                    "4=#8fc7ff"
                    "6=#a1e8e5"
                    "2=#a4dfae"
                    "5=#d2ccff"
                    "1=#edabab"
                    "7=#f3f2f2"
                    "3=#eecfa0"
                  ];
                }
              else
                {
                  background = colors.base00;
                  foreground = colors.base05;
                  selection-background = colors.base0C;
                  selection-foreground = colors.base00;
                  cursor-color = colors.base0C;
                  cursor-text = colors.base00;
                  palette = [
                    "0=${colors.base02}"
                    "1=${colors.base0E}"
                    "2=${colors.base08}"
                    "3=${colors.base0D}"
                    "4=${colors.base07}"
                    "5=${colors.base0D}"
                    "6=${colors.base0A}"
                    "7=${colors.base05}"
                    "8=${colors.base03}"
                    "9=${colors.base0E}"
                    "10=${colors.base08}"
                    "11=${colors.base0D}"
                    "12=${colors.base07}"
                    "13=${colors.base0D}"
                    "14=${colors.base0A}"
                    "15=${colors.base05}"
                  ];
                };
          };
        };

        home.file = {
          ".config/ghostty/shaders" = {
            source = resources + "/ghostty/nixos/shaders";
            recursive = true;
          };
        };
      }
    else
      { };
}
