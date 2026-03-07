{ config, pkgs, ... }:
let
  colors = config.lib.stylix.colors.withHashtag;
  prefix = "ctrl+a";
in
{
  home.packages = with pkgs; [
    ghostty
  ];

  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    enableFishIntegration = true;
    clearDefaultKeybinds = true;
    settings = {
      font-family = "Maple Mono NF CN";
      font-size = 18;
      background-opacity = 0.8;
      background-blur = 64;
      theme = "custom";
      cursor-style = "block";
      cursor-style-blink = false;
      custom-shader = "~/.config/ghostty/shaders/cursor_warp.glsl";
      mouse-hide-while-typing = true;
      window-padding-x = 14;
      window-padding-y = 10;
      window-padding-color = "extend";
      window-decoration = "none";
      shell-integration-features = "sudo";
      keybind = [
			  # Misc
				"ctrl+shift+,=reload_config"
        # Copy and Paste
        "ctrl+shift+c=copy_to_clipboard"
        "ctrl+shift+v=paste_from_clipboard"
        # Tab
        # "${prefix}>c=new_tab"
        # "${prefix}>one=goto_tab:1"
        # "${prefix}>two=goto_tab:2"
        # "${prefix}>three=goto_tab:3"
        # "${prefix}>four=goto_tab:4"
        # "${prefix}>five=goto_tab:5"
        # "${prefix}>n=next_tab"
        # "${prefix}>p=previous_tab"
        # "${prefix}>w=close_tab"
        # Zoom in / out
        "ctrl+shift+plus=increase_font_size:1"
        "ctrl+shift+minus=decrease_font_size:1"
        "ctrl+zero=reset_font_size"
        # Split
        # "${prefix}>h=new_split:right"
        # "${prefix}>v=new_split:down"
        # "${prefix}>m=toggle_split_zoom"
        # "ctrl+h=goto_split:left"
        # "ctrl+j=goto_split:down"
        # "ctrl+k=goto_split:up"
        # "ctrl+l=goto_split:right"
      ];
    };
    themes = {
      custom = {
        background = colors.base00;
        # foreground = colors.base05;
        # selection-background = colors.base0C;
        # selection-foreground = colors.base00;
        # cursor-color = colors.base0C;
        # cursor-text = colors.base00;
        # background = "#1e1e1f";
        foreground = "#cbd5e1";
        cursor-color = "#cbd5e1";
        selection-background = "#cbd5e1";
        selection-foreground = "#1e1e1f";
        palette = [
          # "0=${colors.base02}"
          # "1=${colors.base0E}"
          # "2=${colors.base08}"
          # "3=${colors.base0D}"
          # "4=${colors.base07}"
          # "5=${colors.base0D}"
          # "6=${colors.base0A}"
          # "7=${colors.base05}"
          # "8=${colors.base03}"
          # "9=${colors.base0E}"
          # "10=${colors.base08}"
          # "11=${colors.base0D}"
          # "12=${colors.base07}"
          # "13=${colors.base0D}"
          # "14=${colors.base0A}"
          # "15=${colors.base05}"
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
      };
    };
  };

  home.file = {
    ".config/ghostty/shaders" = {
      source = ./shaders;
      recursive = true;
    };
  };

}
