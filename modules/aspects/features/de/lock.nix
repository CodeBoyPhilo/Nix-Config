{ ... }:
{
  den.aspects.lock.homeManager =
    {
      config,
      hostname,
      lib,
      pkgs,
      inputs,
      ...
    }:
    if hostname == "lanix" then
    let
      monitor = "HDMI-A-3";
      bg = "/home/phil_oh/Pictures/Wallpapers/nature.png";
      fg = "/home/phil_oh/Pictures/Wallpapers/nature-no-bg.png";
      stylix-colors = config.lib.stylix.colors;
      hex2rgb = inputs.nix-colors.lib.conversions.hexToRGBString;
      # Rejected concurrent hyprlock instances can hang and retain GPU resources.
      # Preserve grace unlock on keyboard input or pointer movement (>5 px).
      lockCommand = ''${lib.getExe' pkgs.util-linux "flock"} --nonblock --no-fork "$XDG_RUNTIME_DIR/hyprlock.lock" ${lib.getExe pkgs.hyprlock} --grace 2147483647'';

      # Only Hyprland's dispatcher updates the DPMS flag checked on mouse and keyboard input.
      dpms = action: state: ''if [ "$XDG_CURRENT_DESKTOP" = Hyprland ]; then hyprctl dispatch 'hl.dsp.dpms({ action = "${action}" })'; else wlopm --${state} '*'; fi'';
    in
    {
      home.packages = with pkgs; [
        hyprlock
        hypridle
        wlopm
      ];

      programs = {
        hyprlock = {
          enable = true;
          settings = {
            general = {
              disable_loading_bar = true;
              hide_cursor = true;
              no_fade_in = true;
              no_fade_out = true;
            };
            background = [
              {
                path = bg;
              }
              {
                path = fg;
                zindex = 1;
                keep_aspect_ratio = true;
                rounding = 0;
                border_size = 0;
              }
            ];
            image = [
              {
                monitor = monitor;
                path = "$HOME/.face";
                border_size = 0;
                border_color = "rgba(0, 0, 0, 0)";
                size = 80;
                rounding = -1;
                rotate = 0;
                reload_time = -1;
                position = "0, -620";
                halign = "center";
                valign = "center";
                zindex = 1;
              }
            ];
            label = [
              {
                monitor = monitor;
                text = ''cmd[update:1000] echo -e "$(date +"%H:%M")"'';
                color = "rgba(${hex2rgb "," stylix-colors.base05}, 1)";
                font_size = 380;
                font_family = "Adwaita Sans, Bold";
                position = "150, 500";
                halign = "center";
                valign = "center";
              }
            ];
            input-field = [
              {
                monitor = monitor;
                size = "250, 60";
                position = "0, -700";
                outline_thickness = 2;
                dots_size = 0.15;
                dots_spacing = 0.35;
                dots_center = true;
                fade_on_empty = false;
                placeholder_text = ''<span foreground="##${stylix-colors.base05}">Move mouse or press any key</span>'';
                fail_text = ''<span foreground="##${stylix-colors.base0E}">󰀧</span>  <i>$FAIL</i> <span foreground="##${stylix-colors.base0E}"><b>($ATTEMPTS)</b></span>'';
                fail_timeout = 3000;
                fail_transition = 500;
                hide_input = false;
                halign = "center";
                valign = "center";
                rounding = 8;
                font_family = "Adwaita Sans, Italic";
                outer_color = "rgba(0, 0, 0, 0)";
                inner_color = "rgba(0, 0, 0, 0)";
                font_color = "rgba(${hex2rgb "," stylix-colors.base05}, 1.0)";
                capslock_color = "rgba(${hex2rgb "," stylix-colors.base0D}, 1.0)";
                check_color = "rgba(${hex2rgb "," stylix-colors.base03}, 1.0)";
                fail_color = "rgba(${hex2rgb "," stylix-colors.base0E}, 1.0)";
                zindex = 1;
              }
            ];
          };
        };
      };

      services = {
        hypridle = {
          enable = true;
          settings = {
            general = {
              lock_cmd = lockCommand;
              before_sleep_cmd = lockCommand;
            };
            listener = [
              {
                timeout = 3600;
                on-timeout = lockCommand;
              }
              {
                timeout = 5400;
                on-timeout = dpms "disable" "off";
                on-resume = dpms "enable" "on";
              }
            ];
          };
        };
      };

      # Wake directly even if hypridle misses its idle-resume notification.
      wayland.windowManager.hyprland.settings.config.misc = {
        mouse_move_enables_dpms = true;
        key_press_enables_dpms = true;
      };

      wayland.windowManager.hyprland.settings.bind = [
        {
          _args = [
            "SUPER + L"
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd(${builtins.toJSON lockCommand})")
          ];
        }
      ];

      wayland.windowManager.mango.settings.bind = [
        "SUPER,L,spawn,${lockCommand}"
      ];
    }
    else
      { };
}
