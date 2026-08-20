{ ... }:
{
  den.aspects.niri.homeManager =
    { hostname, inputs, lib, ... }:
    {
      imports = lib.optionals (hostname == "lanix" || hostname == "lenix") ([
        inputs.niri.homeModules.niri
        ({
  config,
  pkgs,
  inputs,
  ...
}:
{
  home.packages = with pkgs; [
    swww
    xwayland-satellite
  ];
  programs.niri = {
    enable = true;
    package = pkgs.niri;
  };
})
        ({ config, pkgs, ... }:
{
  programs.niri.settings.binds = with config.lib.niri.actions; {
    "Mod+Shift+Slash" = {
      hotkey-overlay.title = "Show Hotkey Overlay";
      action = show-hotkey-overlay;
    };
    "Mod+Ctrl+Shift+Q" = {
      hotkey-overlay.title = "Quit Niri";
      action = quit { skip-confirmation = true; };
    };
    "Mod+O" = {
      hotkey-overlay.title = "Toggle Overview";
      action = toggle-overview;
      repeat = false;
    };
    "Mod+Q" = {
      hotkey-overlay.title = "Close Window";
      action = close-window;
      repeat = false;
    };
    # "Mod+Ctrl+3" = {
    #   hotkey-overlay.title = "Capture Window";
    #   action = screenshot-window;
    # };
    # "Mod+Ctrl+4" = {
    #   hotkey-overlay.title = "Capture Region";
    #   action = screenshot { show-pointer = false; };
    # };

    "Mod+G".action = toggle-column-tabbed-display;

    "Mod+H".action = focus-column-left;
    "Mod+J".action = focus-window-or-workspace-down;
    "Mod+K".action = focus-window-or-workspace-up;
    "Mod+L".action = focus-column-right;
    "Mod+Shift+H".action = consume-or-expel-window-left;
    "Mod+Shift+J".action = move-window-down-or-to-workspace-down;
    "Mod+Shift+K".action = move-window-up-or-to-workspace-up;
    "Mod+Shift+L".action = consume-or-expel-window-right;

    "Mod+Left".action = focus-monitor-left;
    "Mod+Down".action = focus-monitor-down;
    "Mod+Up".action = focus-monitor-up;
    "Mod+Right".action = focus-monitor-right;
    "Mod+Shift+Left".action = move-window-to-monitor-left;
    "Mod+Shift+Down".action = move-window-to-monitor-down;
    "Mod+Shift+Up".action = move-window-to-monitor-up;
    "Mod+Shift+Right".action = move-window-to-monitor-right;

    "Mod+Ctrl+J".action = move-workspace-down;
    "Mod+Ctrl+K".action = move-workspace-up;

    "Mod+R".action = switch-preset-column-width;
    "Mod+F".action = maximize-column;
    "Mod+Shift+F".action = fullscreen-window;
    "Mod+C".action = center-column;
    "Super+Left".action = set-column-width "-10%";
    "Super+Down".action = set-window-height "-10%";
    "Super+Up".action = set-window-height "+10%";
    "Super+Right".action = set-column-width "+10%";
    "Mod+1".action = focus-workspace 1;
    "Mod+2".action = focus-workspace 2;
    "Mod+3".action = focus-workspace 3;
    "Mod+4".action = focus-workspace 4;
    "Mod+5".action = focus-workspace 5;
    "Mod+6".action = focus-workspace 6;
    "Mod+7".action = focus-workspace 7;
    "Mod+8".action = focus-workspace 8;
    "Mod+9".action = focus-workspace 9;

    "Mod+T" = {
      hotkey-overlay.title = "Open a Terminal: ghostty";
      action = spawn "ghostty";
    };
    "Mod+E" = {
      hotkey-overlay.title = "Open Editor: Neovide";
      action = spawn "neovide-with-avante";
    };
  };
})
        ({ config, pkgs, ... }:
{
  programs.niri.settings.binds =
    with config.lib.niri.actions;
    let
      dms-ipc = spawn "dms" "ipc";
    in
    {
      "Mod+Space" = {
        hotkey-overlay.title = "Toggle Application Launcher";
        action = dms-ipc "spotlight" "toggle";
      };
      "Mod+Comma" = {
        hotkey-overlay.title = "Toggle Settings";
        action = dms-ipc "settings" "toggle";
      };
      "Mod+N" = {
        hotkey-overlay.title = "Toggle Notepad";
        action = dms-ipc "notepad" "toggle";
      };
      "Super+L" = {
        hotkey-overlay.title = "Toggle Lock Screen";
        action = dms-ipc "lock" "lock";
      };
      "Mod+P" = {
        hotkey-overlay.title = "Toggle Power Menu";
        action = dms-ipc "powermenu" "toggle";
      };
      "Mod+M" = {
        hotkey-overlay.title = "Toggle Process List";
        action = dms-ipc "processlist" "toggle";
      };
      "Mod+V" = {
        hotkey-overlay.title = "Toggle Clipboard Manager";
        action = dms-ipc "clipboard" "toggle";
      };
      "XF86AudioRaiseVolume" = {
        allow-when-locked = true;
        action = dms-ipc "audio" "increment" "3";
      };
      "XF86AudioLowerVolume" = {
        allow-when-locked = true;
        action = dms-ipc "audio" "decrement" "3";
      };
      "XF86AudioMute" = {
        allow-when-locked = true;
        action = dms-ipc "audio" "mute";
      };
      "XF86AudioMicMute" = {
        allow-when-locked = true;
        action = dms-ipc "audio" "micmute";
      };
      "XF86AudioPlay" = {
        action = dms-ipc "mpris" "playPause";
      };
      "XF86AudioStop" = {
        action = dms-ipc "mpris" "playPause";
      };
      "XF86AudioPrev" = {
        action = dms-ipc "mpris" "previous";
      };
      "XF86AudioNext" = {
        action = dms-ipc "mpris" "next";
      };
      "XF86MonBrightnessUp" = {
        allow-when-locked = true;
        action = dms-ipc "brightness" "increment" "5" "";
      };
      "XF86MonBrightnessDown" = {
        allow-when-locked = true;
        action = dms-ipc "brightness" "decrement" "5" "";
      };
    };
})
        ({ config, pkgs, ... }:
{
  programs.niri.settings.input = {
    mod-key = "Alt";
    keyboard = {
      repeat-rate = 40;
      repeat-delay = 300;
    };
    power-key-handling.enable = false;
    warp-mouse-to-focus = {
      enable = true;
      mode = "center-xy";
    };
  };
})
        ({ config, pkgs, ... }:
let
  stylix-colors = config.lib.stylix.colors;
in
{
  programs.niri.settings.layout = {
    gaps = 16;
    center-focused-column = "never";
    preset-column-widths = [
      { proportion = 1. / 3.; }
      { proportion = 0.5; }
      { proportion = 2. / 3.; }
    ];
    default-column-width = {
      proportion = 2. / 3.;
    };
    focus-ring = {
      enable = false;
      width = 2;
      active.color = "#${stylix-colors.base06}";
      inactive.color = "#${stylix-colors.base00}";
    };
    border = {
      enable = true;
      width = 2;
      active.color = "#${stylix-colors.base06}";
      inactive.color = "#${stylix-colors.base00}";
      urgent.color = "#${stylix-colors.base0E}";
    };
    tab-indicator = {
      position = "left";
      width = 8.0;
    };
    shadow = {
      enable = false;
      softness = 30;
      spread = 5;
      offset = {
        x = 0;
        y = 5;
      };
      color = "#0007";
    };
  };
})
        ({ config, pkgs, ... }:
{
  programs.niri.settings = {
    screenshot-path = "~/Pictures/Screenshots/%Y-%m-%d %H-%M-%S.png";
    prefer-no-csd = true;
    cursor = {
      hide-when-typing = true;
    };
    hotkey-overlay = {
      hide-not-bound = true;
      skip-at-startup = true;
    };
  };
})
        ({ config, pkgs, ... }:
{
  programs.niri.settings.outputs = {
    "HDMI-A-3" = {
      scale = 1.0;
      position = {
        x = 0;
        y = 0;
      };
      focus-at-startup = true;
    };
    "HDMI-A-4" = {
      scale = 0.67;
      position = {
        x = -1620;
        y = -470;
      };
      transform.rotation = 90;
    };
  };
})
        ({ config, pkgs, ... }:
{
  programs.niri.settings = {
    window-rules = [
      {
        draw-border-with-background = false;
        geometry-corner-radius = {
          bottom-left = 10.0;
          bottom-right = 10.0;
          top-left = 10.0;
          top-right = 10.0;
        };
        clip-to-geometry = true;
      }
      {
        matches = [
          {
            app-id = "firefox";
            title = "^Picture-in-Picture";
          }
        ];
        open-floating = true;
        default-floating-position = {
          x = 32;
          y = 32;
          relative-to = "bottom-right";
        };
        default-column-width = {
          fixed = 480;
        };
        default-window-height = {
          fixed = 270;
        };
      }
    ];
    layer-rules = [
      {
        matches = [ { namespace = "^swww-daemon"; } ];
        place-within-backdrop = true;
      }
    ];
  };
})
        ({ config, pkgs, ... }:
{
  programs.niri.settings.spawn-at-startup =
    [
      {
        command = [
          "wl-paste"
          "--watch"
          "cliphist"
          "store"
        ];
      }
      {
        command = [
          "wl-paste"
          "--type text"
          "--watch"
          "cliphist"
          "store"
        ];
      }
      { command = [ "fcitx5" ]; }
      { command = [ "swww-daemon" ]; }
      {
        command = [
          "swww"
          "img"
          "/home/phil_oh/Pictures/Wallpapers/nature-blur.png"
        ];
      }
    ];
})
      ]);
    };
}
