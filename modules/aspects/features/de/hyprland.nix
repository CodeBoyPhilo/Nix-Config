{ ... }:
{
  den.aspects.hyprland.homeManager =
    { hostname, lib, ... }:
    {
      imports =
        lib.optionals (hostname == "lanix") [
          (
            {
              config,
              lib,
              pkgs,
              ...
            }:
            {
              # hyprshot is a screenshot grabber and satty is a screenshot editor
              # This config provides comprehensive screenshot functionality for hyprland
              home = {
                file = {
                  "${config.xdg.configHome}/satty/config.toml".text = ''
                    [general]
                    # Start Satty in fullscreen mode
                    fullscreen = false
                    # Exit directly after copy/save action
                    early-exit = false
                    # Select the tool on startup [possible values: pointer, crop, line, arrow, rectangle, text, marker, blur, brush]
                    initial-tool = "pointer"
                    # Configure the command to be called on copy, for example `wl-copy`
                    copy-command = "${pkgs.wl-clipboard}/bin/wl-copy"
                    # Increase or decrease the size of the annotations
                    annotation-size-factor = 2
                    # Filename to use for saving action: https://docs.rs/chrono/latest/chrono/format/strftime/index.html
                    output-filename = "${config.home.homeDirectory}/Pictures/Screenshots/%Y-%m-%d %H-%M-%S.png"
                    save-after-copy = false
                    default-hide-toolbars = false
                    # The primary highlighter: block, freehand
                    primary-highlighter = "block"
                    disable-notifications = false

                    # Font to use for text annotations
                    [font]
                    family = "Work Sans"
                    style = "Bold"
                  '';
                };
                packages = with pkgs; [
                  hyprshot # screenshot grabber
                  satty # screenshot editor
                ];
              };
              wayland.windowManager.hyprland = {
                settings = {
                  bind = [
                    {
                      _args = [
                        "ALT + CTRL + 4"
                        (lib.generators.mkLuaInline "hl.dsp.exec_cmd(${builtins.toJSON "${lib.getExe pkgs.hyprshot} --mode region --raw | ${lib.getExe pkgs.satty} --filename -"})")
                      ];
                    }
                    {
                      _args = [
                        "ALT + CTRL + 3"
                        (lib.generators.mkLuaInline "hl.dsp.exec_cmd(${builtins.toJSON "${lib.getExe pkgs.hyprshot} --mode window --raw | ${lib.getExe pkgs.satty} --filename -"})")
                      ];
                    }
                  ];
                };
              };
            }
          )
          (
            { config, lib, ... }:
            let
              lua = lib.generators.mkLuaInline;
              mod = "ALT";
              bind = keys: dispatcher: {
                _args = [
                  keys
                  (lua dispatcher)
                ];
              };
              exec = keys: command: bind keys "hl.dsp.exec_cmd(${builtins.toJSON command})";
              workspaceOrder = {
                "HDMI-A-3" = [
                  1
                  2
                  3
                  4
                  8
                  9
                  10
                ];
                "DP-6" = [
                  5
                  6
                  7
                ];
              };
            in
            {
              # Imported Lua also needs a reload when Home Manager replaces its store path.
              xdg.configFile."hypr/navigation.lua".onChange = config.xdg.configFile."hypr/hyprland.lua".onChange;

              wayland.windowManager.hyprland = {
                enable = true;
                configType = "lua";
                systemd = {
                  variables = [ "--all" ];
                  extraCommands = lib.mkForce [
                    "systemctl --user stop mango-session.target || true"
                    "systemctl --user stop xdg-desktop-portal-wlr.service || true"
                    "systemctl --user stop hyprland-session.target || true"
                    "systemctl --user start hyprland-session.target"
                    "systemctl --user restart xdg-desktop-portal.service || true"
                  ];
                };
                extraLuaFiles.navigation = ../../../../resources/hyprland/navigation.lua;
                settings = {
                  navigation._var = lua ''require("navigation")'';
                  workspaceOrder._var = workspaceOrder;
                  startupCommands._var = [
                    "hyprpaper"
                    "fcitx5"
                    "env -u LD_LIBRARY_PATH nm-applet --indicator"
                    "wl-paste --watch cliphist store &"
                    "[workspace 1 silent] ghostty"
                    "[workspace 2 silent] zen"
                  ];

                  config = {
                    input = {
                      kb_layout = "us";
                      follow_mouse = 1;
                      sensitivity = 0;
                      repeat_rate = 40;
                      repeat_delay = 300;
                      mouse_refocus = false;
                    };
                    general = {
                      gaps_in = 5;
                      gaps_out = 20;
                      border_size = 3;
                      col = {
                        active_border = "rgba(d2ccffff)";
                        inactive_border = "rgba(00000000)";
                      };
                      layout = "dwindle";
                      allow_tearing = false;
                    };
                    group = {
                      col = {
                        border_active = "rgba(d2ccffff)";
                        border_inactive = "rgba(00000000)";
                      };
                      groupbar = {
                        render_titles = true;
                        font_family = "Maple Mono NF CN";
                        font_weight_active = "bold";
                        height = 30;
                        font_size = 22;
                        text_offset = 5;
                        text_padding = 2;
                        indicator_gap = 2;
                        indicator_height = 5;
                        gaps_out = 6;
                        col = {
                          active = "rgba(d2ccffff)";
                          inactive = "rgba(00000000)";
                        };
                      };
                    };
                    decoration = {
                      rounding = 18;
                      shadow.enabled = false;
                      blur = {
                        enabled = true;
                        size = 10;
                        passes = 3;
                        noise = 0.0117;
                        vibrancy = 0.1696;
                        new_optimizations = true;
                      };
                      dim_inactive = false;
                    };
                    animations.enabled = true;
                    dwindle.preserve_split = true;
                    scrolling = {
                      fullscreen_on_one_column = false;
                      column_width = 0.67;
                      explicit_column_widths = "0.333, 0.5, 0.667, 1.0";
                      follow_focus = true;
                      focus_fit_method = 1;
                    };
                    misc = {
                      force_default_wallpaper = -1;
                      focus_on_activate = true;
                    };
                    xwayland.force_zero_scaling = true;
                  };

                  monitor = [
                    {
                      output = "HDMI-A-3";
                      mode = "preferred";
                      position = "0x0";
                      scale = 1;
                    }
                    {
                      output = "DP-6";
                      mode = "preferred";
                      position = "320x-1080";
                      scale = 1;
                      transform = 2;
                    }
                  ];
                  workspace_rule =
                    lib.concatMap
                      (
                        monitor:
                        map (
                          id:
                          {
                            workspace = toString id;
                            inherit monitor;
                            default = id == 3;
                            animation = if monitor == "DP-6" then "slide" else "slidevert";
                          }
                          // lib.optionalAttrs (id == 1) {
                            layout = "scrolling";
                            layout_opts.direction = "right";
                          }
                        ) workspaceOrder.${monitor}
                      )
                      [
                        "HDMI-A-3"
                        "DP-6"
                      ]
                    ++ [
                      {
                        workspace = "special:editor";
                        layout = "scrolling";
                        layout_opts.direction = "right";
                      }
                    ];
                  device = {
                    name = "epic-mouse-v1";
                    sensitivity = -0.5;
                  };

                  curve =
                    lib.mapAttrsToList
                      (name: points: {
                        _args = [
                          name
                          {
                            type = "bezier";
                            inherit points;
                          }
                        ];
                      })
                      {
                        wind = [
                          [
                            0.05
                            0.9
                          ]
                          [
                            0.1
                            1.05
                          ]
                        ];
                        winIn = [
                          [
                            0.1
                            1.1
                          ]
                          [
                            0.1
                            1.1
                          ]
                        ];
                        winOut = [
                          [
                            0.3
                            (-0.3)
                          ]
                          [
                            0
                            1
                          ]
                        ];
                        liner = [
                          [
                            1
                            1
                          ]
                          [
                            1
                            1
                          ]
                        ];
                        md3_standard = [
                          [
                            0.2
                            0
                          ]
                          [
                            0
                            1
                          ]
                        ];
                        md3_decel = [
                          [
                            0.05
                            0.7
                          ]
                          [
                            0.1
                            1
                          ]
                        ];
                        md3_accel = [
                          [
                            0.3
                            0
                          ]
                          [
                            0.8
                            0.15
                          ]
                        ];
                        overshot = [
                          [
                            0.05
                            0.9
                          ]
                          [
                            0.1
                            1.1
                          ]
                        ];
                        crazyshot = [
                          [
                            0.1
                            1.5
                          ]
                          [
                            0.76
                            0.92
                          ]
                        ];
                        hyprnostretch = [
                          [
                            0.05
                            0.9
                          ]
                          [
                            0.1
                            1.0
                          ]
                        ];
                        menu_decel = [
                          [
                            0.1
                            1
                          ]
                          [
                            0
                            1
                          ]
                        ];
                        menu_accel = [
                          [
                            0.38
                            0.04
                          ]
                          [
                            1
                            0.07
                          ]
                        ];
                        easeInOutCirc = [
                          [
                            0.85
                            0
                          ]
                          [
                            0.15
                            1
                          ]
                        ];
                        easeOutCirc = [
                          [
                            0
                            0.55
                          ]
                          [
                            0.45
                            1
                          ]
                        ];
                        easeOutExpo = [
                          [
                            0.16
                            1
                          ]
                          [
                            0.3
                            1
                          ]
                        ];
                        softAcDecel = [
                          [
                            0.26
                            0.26
                          ]
                          [
                            0.15
                            1
                          ]
                        ];
                        md2 = [
                          [
                            0.4
                            0
                          ]
                          [
                            0.2
                            1
                          ]
                        ];
                      };
                  animation = [
                    {
                      leaf = "border";
                      enabled = true;
                      speed = 1;
                      bezier = "liner";
                    }
                    {
                      leaf = "borderangle";
                      enabled = true;
                      speed = 30;
                      bezier = "liner";
                      style = "loop";
                    }
                    {
                      leaf = "windows";
                      enabled = true;
                      speed = 6;
                      bezier = "wind";
                      style = "slide";
                    }
                    {
                      leaf = "windowsIn";
                      enabled = true;
                      speed = 6;
                      bezier = "winIn";
                      style = "slide";
                    }
                    {
                      leaf = "windowsOut";
                      enabled = true;
                      speed = 5;
                      bezier = "winOut";
                      style = "slide";
                    }
                    {
                      leaf = "windowsMove";
                      enabled = true;
                      speed = 5;
                      bezier = "wind";
                      style = "slide";
                    }
                    {
                      leaf = "fade";
                      enabled = true;
                      speed = 3;
                      bezier = "md3_decel";
                    }
                    {
                      leaf = "layersIn";
                      enabled = true;
                      speed = 3;
                      bezier = "menu_decel";
                      style = "slide";
                    }
                    {
                      leaf = "layersOut";
                      enabled = true;
                      speed = 1.6;
                      bezier = "menu_accel";
                    }
                    {
                      leaf = "fadeLayersIn";
                      enabled = true;
                      speed = 2;
                      bezier = "menu_decel";
                    }
                    {
                      leaf = "fadeLayersOut";
                      enabled = true;
                      speed = 4.5;
                      bezier = "menu_accel";
                    }
                    {
                      leaf = "workspaces";
                      enabled = true;
                      speed = 7;
                      bezier = "menu_decel";
                      style = "slidevert";
                    }
                    {
                      leaf = "workspaces";
                      enabled = true;
                      speed = 5;
                      bezier = "wind";
                      style = "slidevert";
                    }
                    {
                      leaf = "specialWorkspace";
                      enabled = true;
                      speed = 3;
                      bezier = "md3_decel";
                      style = "slidefadevert 15%";
                    }
                    {
                      leaf = "specialWorkspace";
                      enabled = true;
                      speed = 3;
                      bezier = "md3_decel";
                      style = "slidevert";
                    }
                  ];

                  window_rule = [
                    {
                      match.workspace = "5";
                      float = true;
                    }
                    {
                      match.class = ".*";
                      suppress_event = "maximize";
                    }
                    {
                      match.class = "^(com.mitchellh.ghostty)$";
                      opacity = "0.8 0.8";
                    }
                  ]
                  ++
                    map
                      (workspace: {
                        match = {
                          class = "^(com.mitchellh.ghostty)$";
                          inherit workspace;
                        };
                        opacity = "1.0 1.0";
                      })
                      [
                        "special:editor"
                        "5"
                        "6"
                        "7"
                      ];
                  layer_rule = {
                    match.namespace = "vicinae";
                    blur = true;
                    ignore_alpha = 0;
                    no_anim = true;
                  };

                  on._args = [
                    "hyprland.start"
                    (lua ''
                      function()
                        for _, command in ipairs(startupCommands) do
                          hl.exec_cmd(command)
                        end
                      end
                    '')
                  ];
                  bind = [
                    (exec "${mod} + SPACE" "vicinae toggle")
                    # Handy's Tauri shortcut is unreliable on Wayland.
                    (exec "CTRL + ALT + SPACE" "handy --toggle-transcription")

                    (exec "${mod} + SHIFT + V" "dms ipc call clipboard toggle")
                    (exec "${mod} + comma" "dms ipc call settings toggle")
                    (exec "${mod} + SHIFT + N" "dms ipc call notepad toggle")
                    (exec "${mod} + SHIFT + P" "dms ipc call powermenu toggle")
                    (exec "${mod} + C" "dms ipc call control-center toggle")

                    (exec "${mod} + T" "ghostty")
                    (bind "${mod} + Q" "hl.dsp.window.close()")
                    (bind "${mod} + SHIFT + CTRL + Q" "hl.dsp.exit()")
                    (bind "${mod} + V" ''hl.dsp.window.float({ action = "toggle" })'')
                    (bind "${mod} + P" "hl.dsp.window.pseudo()")
                    (bind "${mod} + S" ''hl.dsp.layout("togglesplit")'')
                    (bind "${mod} + F" ''hl.dsp.window.fullscreen({ mode = "maximized" })'')
                    (bind "${mod} + SHIFT + F" ''hl.dsp.window.fullscreen({ mode = "fullscreen" })'')

                    (bind "${mod} + E" ''hl.dsp.workspace.toggle_special("editor")'')
                    (bind "${mod} + SHIFT + E" ''hl.dsp.window.move({ workspace = "special:editor", follow = true })'')
                    (bind "${mod} + O" ''
                      function()
                        hl.config({ scrolling = { focus_fit_method = 1 - hl.get_config("scrolling.focus_fit_method") } })
                      end
                    '')
                    (bind "${mod} + M" ''hl.dsp.workspace.toggle_special("btop")'')
                    (exec "${mod} + SHIFT + M" "[workspace special:btop] ghostty --title=btop -e btop")
                    (bind "${mod} + Z" ''hl.dsp.workspace.toggle_special("zotero")'')
                    (exec "${mod} + SHIFT + Z" "[workspace special:zotero] zotero")

                    (bind "${mod} + G" "hl.dsp.group.toggle()")
                    (bind "${mod} + B" "hl.dsp.group.prev()")
                    (bind "${mod} + N" "hl.dsp.group.next()")
                    (bind "${mod} + CTRL + M" ''hl.dsp.layout("colresize +conf")'')
                    (bind "${mod} + CTRL + N" ''hl.dsp.layout("colresize -conf")'')
                    (bind "${mod} + mouse_down" ''hl.dsp.focus({ workspace = "e+1" })'')
                    (bind "${mod} + mouse_up" ''hl.dsp.focus({ workspace = "e-1" })'')
                    {
                      _args = [
                        "${mod} + mouse:272"
                        (lua "hl.dsp.window.drag()")
                        { mouse = true; }
                      ];
                    }
                    {
                      _args = [
                        "${mod} + mouse:273"
                        (lua "hl.dsp.window.resize()")
                        { mouse = true; }
                      ];
                    }
                  ]
                  ++
                    map
                      (
                        key: bind "${mod} + ${key}" ''function() return navigation.navigate("${key}", workspaceOrder) end''
                      )
                      [
                        "h"
                        "j"
                        "k"
                        "l"
                      ]
                  ++
                    lib.mapAttrsToList
                      (key: direction: bind "${mod} + ${key}" "hl.dsp.focus({ monitor = ${builtins.toJSON direction} })")
                      {
                        left = "l";
                        up = "u";
                        down = "d";
                        right = "r";
                      }
                  ++ lib.concatMap (
                    id:
                    let
                      key = if id == 10 then "0" else toString id;
                    in
                    [
                      (bind "${mod} + ${key}" "hl.dsp.focus({ workspace = ${toString id} })")
                      (bind "${mod} + SHIFT + ${key}" "hl.dsp.window.move({ workspace = ${toString id}, follow = true })")
                    ]
                  ) (lib.range 1 10)
                  ++
                    lib.mapAttrsToList
                      (
                        key: direction:
                        bind "${mod} + SHIFT + ${key}" "hl.dsp.window.move({ direction = ${builtins.toJSON direction}, group_aware = true })"
                      )
                      {
                        h = "left";
                        j = "down";
                        k = "up";
                        l = "right";
                      }
                  ++ lib.mapAttrsToList (key: command: exec key command) {
                    XF86AudioRaiseVolume = "wpctl set-volume @DEFAULT_SINK@ 0.05+";
                    XF86AudioLowerVolume = "wpctl set-volume @DEFAULT_SINK@ 0.05-";
                    XF86AudioNext = "playerctl --player=playerctld next";
                    XF86AudioPrev = "playerctl --player=playerctld previous";
                    XF86AudioPlay = "playerctl --player=playerctld play-pause";
                    XF86AudioStop = "playerctl --player=playerctld play-pause";
                    XF86AudioMute = "wpctl set-mute @DEFAULT_SINK@ toggle";
                  };
                };
              };
            }
          )
        ]
        ++ lib.optionals (hostname == "lenix") [
          (
            {
              config,
              hostname,
              lib,
              pkgs,
              inputs,
              ...
            }:
            let
              monitor = "eDP-1";
              background = "/home/phil_oh/Pictures/Wallpapers/nature.png";
              stylix-colors = config.lib.stylix.colors;
              hex2rgb = inputs.nix-colors.lib.conversions.hexToRGBString;

            in
            {
              home.packages = with pkgs; [
                hyprlock
                hypridle
              ];

              programs = {
                hyprlock = {
                  enable = true;
                  settings = {
                    general = {
                      disable_loading_bar = true;
                      grace = 5;
                      hide_cursor = true;
                      immediate_render = true;
                      no_fade_in = false;
                      no_fade_out = false;
                    };
                    background = [
                      {
                        path = background;
                        blur_passes = 3;
                        blur_size = 12;
                        color = "rgb(${hex2rgb "," stylix-colors.base00})";
                      }
                    ];
                    image = [
                      {
                        # Avatar
                        monitor = monitor;
                        path = "$HOME/.face";
                        border_size = 2;
                        border_color = "rgba(${hex2rgb "," stylix-colors.base07}, 0.7)";
                        size = 140;
                        rounding = -1;
                        rotate = 0;
                        reload_time = -1;
                        position = "0, 40";
                        halign = "center";
                        valign = "center";
                      }
                    ];
                    label = [
                      {
                        # Date (1 hour)
                        monitor = monitor;
                        text = ''cmd[update:3600000] echo -e "$(date +"%a, %d %b")"'';
                        color = "rgba(${hex2rgb "," stylix-colors.base05}, 0.9)";
                        font_size = 25;
                        font_family = "Maple Mono NF CN";
                        position = "0, 440";
                        halign = "center";
                        valign = "center";
                      }
                      {
                        # Weather (30min)
                        monitor = monitor;
                        text = ''cmd[update:1800000] ${lib.getExe pkgs.curl} -sLq "wttr.in?format=%c+%t"'';
                        color = "rgba(${hex2rgb "," stylix-colors.base05}, 0.9)";
                        font_size = 16;
                        font_family = "Maple Mono NF CN";
                        position = "0, 390";
                        halign = "center";
                        valign = "center";
                      }
                      {
                        # Time Border left
                        monitor = monitor;
                        text = "$TIME";
                        color = "rgba(${hex2rgb "," stylix-colors.base05}, 0.9)";
                        font_size = 120;
                        font_family = "Maple Mono NF CN";
                        position = "-4, 250";
                        halign = "center";
                        valign = "center";
                        zindex = 0;
                      }
                      {
                        # Time Border right
                        monitor = monitor;
                        text = "$TIME";
                        color = "rgba(${hex2rgb "," stylix-colors.base05}, 0.9)";
                        font_size = 120;
                        font_family = "Maple Mono NF CN";
                        position = "4, 250";
                        halign = "center";
                        valign = "center";
                        zindex = 0;
                      }
                      {
                        # Time Border up
                        monitor = monitor;
                        text = "$TIME";
                        color = "rgba(${hex2rgb "," stylix-colors.base05}, 0.9)";
                        font_size = 120;
                        font_family = "Maple Mono NF CN";
                        position = "0, 246";
                        halign = "center";
                        valign = "center";
                        zindex = 0;
                      }
                      {
                        # Time Border down
                        monitor = monitor;
                        text = "$TIME";
                        color = "rgba(${hex2rgb "," stylix-colors.base05}, 0.9)";
                        font_size = 120;
                        font_family = "Maple Mono NF CN";
                        position = "0, 254";
                        halign = "center";
                        valign = "center";
                        zindex = 0;
                      }
                      {
                        # Time
                        monitor = monitor;
                        text = "$TIME";
                        color = "rgba(${hex2rgb "," stylix-colors.base05}, 0.9)";
                        font_size = 120;
                        font_family = "Maple Mono NF CN";
                        position = "0, 250";
                        halign = "center";
                        valign = "center";
                        zindex = 1;
                      }
                      {
                        # Username
                        monitor = monitor;
                        text = ''<span foreground="##${stylix-colors.base07}">󰝴</span> $DESC'';
                        color = "rgba(${hex2rgb "," stylix-colors.base05}, 1.0)";
                        font_size = 18;
                        font_family = "Maple Mono NF CN";
                        position = "0, -130";
                        halign = "center";
                        valign = "center";
                      }
                    ];
                    # Username box
                    shape = [
                      {
                        monitor = monitor;
                        size = "420, 60";
                        position = "0, -130";
                        color = "rgba(${hex2rgb "," stylix-colors.base01}, 1.0)";
                        rounding = 8;
                        border_size = 2;
                        border_color = "rgba(${hex2rgb "," stylix-colors.base01}, 1.0)";
                        rotate = 0;
                        xray = false; # do not make a "hole" in the background
                        halign = "center";
                        valign = "center";
                      }
                    ];
                    # Password
                    input-field = [
                      {
                        monitor = monitor;
                        size = "420, 60";
                        position = "0, -210";
                        outline_thickness = 2;
                        dots_size = 0.35;
                        dots_spacing = 0.25;
                        dots_center = true;
                        fade_on_empty = false;
                        placeholder_text = ''<span foreground="##${stylix-colors.base07}"><big>  󰌋  </big></span>'';
                        fail_text = ''<span foreground="##${stylix-colors.base0E}">󰀧</span>  <i>$FAIL</i> <span foreground="##${stylix-colors.base0E}"><b>($ATTEMPTS)</b></span>'';
                        fail_timeout = 3000; # milliseconds before fail_text and fail_color disappears
                        fail_transition = 500; # transition time in ms between normal outer_color and fail_color
                        hide_input = false;
                        halign = "center";
                        valign = "center";
                        rounding = 8;
                        outer_color = "rgba(${hex2rgb "," stylix-colors.base07}, 1.0)";
                        inner_color = "rgba(${hex2rgb "," stylix-colors.base01}, 1.0)";
                        font_color = "rgba(${hex2rgb "," stylix-colors.base05}, 1.0)";
                        capslock_color = "rgba(${hex2rgb "," stylix-colors.base0D}, 1.0)";
                        check_color = "rgba(${hex2rgb "," stylix-colors.base09}, 1.0)";
                        fail_color = "rgba(${hex2rgb "," stylix-colors.base0F}, 1.0)";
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
                      lock_cmd = "${lib.getExe pkgs.hyprlock}";
                      before_sleep_cmd = "${lib.getExe pkgs.hyprlock}";
                    };
                    listener = [
                      {
                        timeout = 3600;
                        on-timeout = "${lib.getExe pkgs.hyprlock}";
                      }
                      {
                        timeout = 5400;
                        on-timeout = "hyprctl dispatch dpms off";
                        on-resume = "hyprctl dispatch dpms on";
                      }
                    ];
                  };
                };
              };
              wayland.windowManager.hyprland = {
                settings = {
                  bind = [
                    "$SUPER, l, exec, ${lib.getExe pkgs.hyprlock} --immediate"
                  ];
                };
              };
            }
          )
          (
            {
              config,
              lib,
              pkgs,
              ...
            }:
            {
              # hyprshot is a screenshot grabber and satty is a screenshot editor
              # This config provides comprehensive screenshot functionality for hyprland
              home = {
                file = {
                  "${config.xdg.configHome}/satty/config.toml".text = ''
                    [general]
                    # Start Satty in fullscreen mode
                    fullscreen = false
                    # Exit directly after copy/save action
                    early-exit = false
                    # Select the tool on startup [possible values: pointer, crop, line, arrow, rectangle, text, marker, blur, brush]
                    initial-tool = "pointer"
                    # Configure the command to be called on copy, for example `wl-copy`
                    copy-command = "${pkgs.wl-clipboard}/bin/wl-copy"
                    # Increase or decrease the size of the annotations
                    annotation-size-factor = 2
                    # Filename to use for saving action: https://docs.rs/chrono/latest/chrono/format/strftime/index.html
                    output-filename = "${config.home.homeDirectory}/Pictures/Screenshots/%Y-%m-%d %H-%M-%S.png"
                    save-after-copy = false
                    default-hide-toolbars = false
                    # The primary highlighter: block, freehand
                    primary-highlighter = "block"
                    disable-notifications = false

                    # Font to use for text annotations
                    [font]
                    family = "Work Sans"
                    style = "Bold"
                  '';
                };
                packages = with pkgs; [
                  hyprshot # screenshot grabber
                  satty # screenshot editor
                ];
              };
              wayland.windowManager.hyprland = {
                settings = {
                  bind = [
                    "$mainMod CTRL, 4, exec, ${lib.getExe pkgs.hyprshot} --mode region --raw | ${lib.getExe pkgs.satty} --filename -"
                    "$mainMod CTRL, 3, exec, ${lib.getExe pkgs.hyprshot} --mode window --raw | ${lib.getExe pkgs.satty} --filename -"
                  ];
                };
              };
            }
          )
          (
            {
              config,
              lib,
              pkgs,
              ...
            }:
            let
              stylix-colors = config.lib.stylix.colors;
            in
            {

              wayland.windowManager.hyprland = {
                enable = true;
                # systemd.enable = false;
                systemd.variables = [ "--all" ];
                # package = null;
                # portalPackage = null;
                settings = {
                  "$mainMod" = "ALT";
                  "$terminal" = "ghostty";
                  "$fileManager" = "dolphin";
                  monitor = [
                    "eDP-1,preferred,0x0,2"
                    "DP-8,preferred,1600x0,1"
                    "DP-9,preferred,-1920x0,1"
                  ];
                  workspace = [
                    "1,monitor:eDP-1,default:true"
                    "2,monitor:eDP-1"
                    "3,monitor:eDP-1"
                    "4,monitor:eDP-1"
                    "5,monitor:eDP-1"
                    "6,monitor:eDP-1"
                    "7,monitor:eDP-1"
                    "8,monitor:eDP-1"
                    "9,monitor:eDP-1"
                    "10,monitor:eDP-1"
                  ];
                  exec-once = [
                    # "waybar"
                    # "swaync"
                    # "hypridle"
                    # "hyprpaper"
                    # "swww-daemon"
                    # "swww img /home/phil_oh/Pictures/wallpapers/A.png"
                    "fcitx5"
                    # "systemctl --user start hyprpolkitagent"
                    "wl-paste --watch cliphist store &"
                    "lxqt-policykit-agent"
                    "[workspace 1 silent] ghostty"
                    "[workspace 2 silent] zen"
                    # "[workspace 8 silent] wechat"
                    "[workspace 10 silent] tidal-hifi"
                  ];
                  # exec = [
                  #   "hyprctl dispatch submap global"
                  # ];
                  # submap = "global";
                  input = {
                    kb_layout = "us";
                    follow_mouse = 1;
                    sensitivity = 0;
                    repeat_rate = 40;
                    repeat_delay = 300;
                    mouse_refocus = false;
                  };
                  general = {
                    gaps_in = 5;
                    gaps_out = 20;
                    border_size = 0;
                    "col.active_border" = "rgb(${stylix-colors.base00})"; # base
                    "col.inactive_border" = "rgb(${stylix-colors.base00})"; # base
                    layout = "dwindle";
                    allow_tearing = false;
                  };
                  group = {
                    "col.border_active" = "rgb(${stylix-colors.base07})"; # blue
                    "col.border_inactive" = "rgb(${stylix-colors.base00})"; # base
                    groupbar = {
                      render_titles = false;
                      "col.active" = "rgb(${stylix-colors.base07})"; # blue
                      "col.inactive" = "rgb(${stylix-colors.base00})"; # base
                    };
                  };
                  gesture = [
                    "3, horizontal, workspace"
                  ];
                  decoration = {
                    rounding = 10;
                    blur = {
                      enabled = false;
                      size = 3;
                      passes = 1;
                    };
                    dim_inactive = true;
                    dim_strength = 0.2;
                    # dim_around = 0.4;
                  };
                  animations = {
                    enabled = true;
                    bezier = [
                      "wind, 0.05, 0.9, 0.1, 1.05"
                      "winIn, 0.1, 1.1, 0.1, 1.1"
                      "winOut, 0.3, -0.3, 0, 1"
                      "liner, 1, 1, 1, 1"
                      "md3_standard, 0.2, 0, 0, 1"
                      "md3_decel, 0.05, 0.7, 0.1, 1"
                      "md3_accel, 0.3, 0, 0.8, 0.15"
                      "overshot, 0.05, 0.9, 0.1, 1.1"
                      "crazyshot, 0.1, 1.5, 0.76, 0.92 "
                      "hyprnostretch, 0.05, 0.9, 0.1, 1.0"
                      "menu_decel, 0.1, 1, 0, 1"
                      "menu_accel, 0.38, 0.04, 1, 0.07"
                      "easeInOutCirc, 0.85, 0, 0.15, 1"
                      "easeOutCirc, 0, 0.55, 0.45, 1"
                      "easeOutExpo, 0.16, 1, 0.3, 1"
                      "softAcDecel, 0.26, 0.26, 0.15, 1"
                      "md2, 0.4, 0, 0.2, 1"
                    ];
                    animation = [
                      "border, 1, 1, liner"
                      "borderangle, 1, 30, liner, loop"
                      "windows, 1, 6, wind, slide"
                      "windowsIn, 1, 6, winIn, slide"
                      "windowsOut, 1, 5, winOut, slide"
                      "windowsMove, 1, 5, wind, slide"
                      "fade, 1, 3, md3_decel"
                      "layersIn, 1, 3, menu_decel, slide"
                      "layersOut, 1, 1.6, menu_accel"
                      "fadeLayersIn, 1, 2, menu_decel"
                      "fadeLayersOut, 1, 4.5, menu_accel"
                      "workspaces, 1, 7, menu_decel, slide"
                      "workspaces, 1, 5, wind"
                      "specialWorkspace, 1, 3, md3_decel, slidefadevert 15%"
                      "specialWorkspace, 1, 3, md3_decel, slidevert"
                    ];
                  };
                  dwindle = {
                    preserve_split = true;
                  };
                  misc = {
                    force_default_wallpaper = -1;
                    focus_on_activate = true;
                  };
                  device = {
                    name = "epic-mouse-v1";
                    sensitivity = -0.5;
                  };
                  xwayland = {
                    force_zero_scaling = false;
                  };
                  windowrule = [
                    "suppress_event maximize, match:class .*"
                    "no_dim on, match:class ^(firefox)"
                    "border_size 0, match:class (neovim)"
                    "border_size 0, match:class (nvim)"
                    # "suppress_event maximize, match:class .*"
                    # "no_dim on, match:class ^(firefox)"
                    # "dim_around on, match:class ^(ghostty)"
                    # "workspace special:editor, match:class ^(neovide)$"
                    # "workspace special:obsidian, match:class ^(obsidian)$"
                    # "workspace special:btop, match:title ^(btop)$"
                  ];
                  layerrule = [
                    "blur on, ignore_alpha 0, match:namespace vicinae"
                    "no_anim on, match:namespace vicinae"
                  ];
                  bind = [
                    # Launcher keybind
                    "$mainMod, space, exec, vicinae toggle"

                    # DMS keybinds
                    "$mainMod SHIFT, V, exec, dms ipc call clipboard toggle"
                    "$mainMod, comma, exec, dms ipc call settings toggle"
                    "$mainMod SHIFT, N, exec, dms ipc call notepad toggle"
                    "$SUPER, L, exec, dms ipc call lock lock"
                    "$mainMod SHIFT, P, exec, dms ipc call powermenu toggle"
                    "$mainMod, C, exec, dms ipc call control-center toggle"
                    ", XF86AudioRaiseVolume, exec, dms ipc call audio increment 3"
                    ", XF86AudioLowerVolume, exec, dms ipc call audio decrement 3"
                    ", XF86AudioNext, exec, dms ipc call mpris next"
                    ", XF86AudioPrev, exec, dms ipc call mpris previous"
                    ", XF86AudioPlay, exec, dms ipc call mpris playPause"
                    ", XF86AudioStop, exec, dms ipc call mpris playPause"
                    ", XF86AudioMute, exec, dms ipc call audio mute"
                    '', XF86MonBrightnessUp, exec, dms ipc call brightness increment 5 ""''
                    '', XF86MonBrightnessDown, exec, dms ipc call brightness decrement 5 ""''

                    "$mainMod, T, exec, $terminal"
                    "$mainMod, Q, killactive,"
                    "$mainMod SHIFT CTRL, Q, exit,"
                    # "$mainMod, E, exec, neovide-with-avante"
                    "$mainMod, V, togglefloating," # TODO: change this
                    # "$mainMod, space, global, caelestia:launcher"
                    "$mainMod, P, pseudo,"
                    "$mainMod, S, layoutmsg, togglesplit"

                    "$mainMod, f, fullscreen,1"
                    "$mainMod SHIFT, f, fullscreen,0"

                    "$mainMod, h, movefocus, l"
                    "$mainMod, j, movefocus, d"
                    "$mainMod, k, movefocus, u"
                    "$mainMod, l, movefocus, r"
                    # "$mainMod SHIFT, h, swapwindow, l"
                    # "$mainMod SHIFT, j, swapwindow, d"
                    # "$mainMod SHIFT, k, swapwindow, u"
                    # "$mainMod SHIFT, l, swapwindow, r"

                    "$mainMod, 1, workspace, 1"
                    "$mainMod, 2, workspace, 2"
                    "$mainMod, 3, workspace, 3"
                    "$mainMod, 4, workspace, 4"
                    "$mainMod, 5, workspace, 5"
                    "$mainMod, 6, workspace, 6"
                    "$mainMod, 7, workspace, 7"
                    "$mainMod, 8, workspace, 8"
                    "$mainMod, 9, workspace, 9"
                    "$mainMod, 0, workspace, 10"
                    "$mainMod SHIFT, 1, movetoworkspace, 1"
                    "$mainMod SHIFT, 2, movetoworkspace, 2"
                    "$mainMod SHIFT, 3, movetoworkspace, 3"
                    "$mainMod SHIFT, 4, movetoworkspace, 4"
                    "$mainMod SHIFT, 5, movetoworkspace, 5"
                    "$mainMod SHIFT, 6, movetoworkspace, 6"
                    "$mainMod SHIFT, 7, movetoworkspace, 7"
                    "$mainMod SHIFT, 8, movetoworkspace, 8"
                    "$mainMod SHIFT, 9, movetoworkspace, 9"
                    "$mainMod SHIFT, 0, movetoworkspace, 10"

                    "$mainMod, E, togglespecialworkspace, editor"
                    "$mainMod SHIFT, E, exec, [workspace special:editor] neovide-with-avante"
                    "$mainMod, O, exec, ${pkgs.hyprland}/bin/hyprctl keyword scrolling:focus_fit_method $((1 - $(${pkgs.hyprland}/bin/hyprctl -j getoption scrolling:focus_fit_method | ${pkgs.jq}/bin/jq .int)))"
                    "$mainMod, M, togglespecialworkspace, btop"
                    "$mainMod SHIFT, M, exec, [workspace special:btop] ghostty --title=btop -e btop"
                    "$mainMod, Z, togglespecialworkspace, zotero"
                    "$mainMod SHIFT, Z, exec, [workspace special:zotero] zotero"

                    "$mainMod, G, togglegroup"
                    "$mainMod SHIFT, h, movewindoworgroup, l"
                    "$mainMod SHIFT, j, movewindoworgroup, d"
                    "$mainMod SHIFT, k, movewindoworgroup, u"
                    "$mainMod SHIFT, l, movewindoworgroup, r"
                    "$mainMod, B, changegroupactive, b"
                    "$mainMod, N, changegroupactive, f"

                    "$mainMod, mouse_down, workspace, e+1"
                    "$mainMod, mouse_up, workspace, e-1"

                    # ", XF86AudioRaiseVolume, exec, wpctl set-volume @DEFAULT_SINK@ 0.05+"
                    # ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_SINK@ 0.05-"
                    # ", XF86AudioNext, exec, playerctl next"
                    # ", XF86AudioPrev, exec, playerctl previous"
                    # ", XF86AudioPlay, exec, playerctl play-pause"
                    # ", XF86AudioStop, exec, playerctl play-pause"
                    # ", XF86AudioMute, exec, wpctl set-mute @DEFAULT_SINK@ toggle"
                    # ", XF86MonBrightnessUp, exec, brightnessctl set +5%"
                    # ", XF86MonBrightnessDown, exec, brightnessctl set 5%-"
                  ];
                  bindm = [
                    "$mainMod, mouse:272, movewindow"
                    "$mainMod, mouse:273, resizewindow"
                  ];
                };
              };
            }
          )
        ];
    };
}
