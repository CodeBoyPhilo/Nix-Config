{ ... }:
{
  den.aspects.mangowm.homeManager =
    { hostname, lib, ... }:
    {
      imports = lib.optionals (hostname == "lanix") [
        ({
  inputs,
  lib,
  pkgs,
  ...
}:
let
  system = pkgs.stdenv.hostPlatform.system;
  scenefx = inputs.mango.inputs.scenefx.packages.${system}.scenefx.overrideAttrs (_: {
    buildInputs = with pkgs; [
      libdrm
      libxkbcommon
      pixman
      libGL
      mesa
      wayland
      wayland-protocols
      wlroots_0_19
      libgbm
      libxcb
      libxcb-wm
    ];
  });
  mango = inputs.mango.packages.${system}.mango.override { inherit scenefx; };
in
{
  imports = [ inputs.mango.hmModules.mango ];

  home.packages = with pkgs; [
    cliphist
    grim
    playerctl
    satty
    slurp
    swww
    wl-clipboard
    wlopm
    wlr-randr
  ];

  wayland.windowManager.mango = {
    enable = true;
    package = mango;

    systemd = {
      enable = true;
      extraCommands = lib.mkForce [
        "systemctl --user reset-failed"
        "systemctl --user stop hyprland-session.target || true"
        "systemctl --user stop mango-session.target || true"
        "systemctl --user start mango-session.target"
        "systemctl --user restart xdg-desktop-portal-wlr.service || true"
        "systemctl --user restart xdg-desktop-portal.service || true"
      ];
    };

    settings = {
      monitorrule = [
        # Keep coordinates positive. MangoWM docs warn negative coordinates break XWayland clicks.
        "name:^HDMI-A-4$,x:0,y:0,scale:1,rr:1"
        "name:^HDMI-A-3$,x:1080,y:0,scale:1,rr:0"
      ];

      xkb_rules_layout = "us";
      repeat_rate = 40;
      repeat_delay = 300;
      sloppyfocus = 1;
      focus_cross_monitor = 0;
      focus_cross_tag = 0;

      # DMS-recommended Mango appearance baseline.
      border_radius = 18;
      borderpx = 3;
      focused_opacity = 1.0;
      unfocused_opacity = 1.0;
      gappih = 5;
      gappiv = 5;
      gappoh = 5;
      gappov = 5;
      shadows = 1;
      shadow_only_floating = 1;
      shadows_size = 10;
      shadows_blur = 15;

      blur = 1;
      blur_params_radius = 15;
      blur_params_noise = 0.08;

      focuscolor = "0x8fc7ffff";
      maximizescreencolor = "0x8fc7ffff";
      scratchpadcolor = "0x8fc7ffff";
      bordercolor = "0x00000000";

      animations = 1;
      layer_animations = 1;

      new_is_master = 0;

      scroller_default_proportion = 0.6;
      scroller_default_proportion_single = 0.6;
      scroller_proportion_preset = "0.333,0.5,0.667,1.0";
      scroller_focus_center = 1;
      scroller_prefer_center = 1;
      scroller_prefer_overspread = 1;
      edge_scroller_pointer_focus = 1;

      env = [
        "QT_QPA_PLATFORM,wayland"
        "ELECTRON_OZONE_PLATFORM_HINT,auto"
        "QT_QPA_PLATFORMTHEME,gtk3"
      ];

      layerrule = [
        "noanim:1,layer_name:^dms"
      ];

      windowrule = [
        "isfloating:1,appid:^org\\.quickshell$"
        "isfloating:1,appid:^satty$"

        "isnamedscratchpad:1,width:1600,height:1000,title:^editor-scratch$"
        "isnamedscratchpad:1,width:1000,height:700,title:^btop-scratch$"
        "isnamedscratchpad:1,width:1600,height:1000,title:^obsidian-scratch$"
        "isnamedscratchpad:1,width:1600,height:1000,title:^zotero-scratch$"
      ];

      tagrule = [
        "id:1,monitor_name:HDMI-A-3,layout_name:scroller"
        "id:2,monitor_name:HDMI-A-3,layout_name:tile"
        "id:3,monitor_name:HDMI-A-3,layout_name:tile"
        "id:4,monitor_name:HDMI-A-3,layout_name:tile"
        "id:5,monitor_name:HDMI-A-4,layout_name:tile"
        "id:6,monitor_name:HDMI-A-4,layout_name:tile"
        "id:7,monitor_name:HDMI-A-4,layout_name:tile"
        "id:8,monitor_name:HDMI-A-3,layout_name:tile"
        "id:9,monitor_name:HDMI-A-3,layout_name:tile"
      ];

      bind = [
        # Required user bind.
        "ALT,t,spawn,ghostty"

        # DMS essentials.
        "ALT,space,spawn,dms ipc call spotlight toggle"
        "ALT+SHIFT,V,spawn,dms ipc call clipboard toggle"
        "ALT,comma,spawn,dms ipc call settings toggle"
        "ALT,N,spawn,dms ipc call notifications toggle"
        "ALT+SHIFT,N,spawn,dms ipc call notepad toggle"
        "ALT+SHIFT,P,spawn,dms ipc call powermenu toggle"
        "ALT,C,spawn,dms ipc call control-center toggle"
        "ALT,Y,spawn,dms ipc call dankdash wallpaper"

        # Session survival.
        "ALT,Q,killclient"
        "ALT+SHIFT+CTRL,Q,quit"
        "ALT,F,togglemaximizescreen"
        "ALT+SHIFT,F,togglefullscreen"
        "SUPER,R,reload_config"

        # Focus.
        "ALT,h,focusdir,left"
        "ALT,j,focusdir,down"
        "ALT,k,focusdir,up"
        "ALT,l,focusdir,right"
        "ALT,Left,focusmon,left"
        "ALT,Right,focusmon,right"

        # Layout
        "ALT+SHIFT,t,setlayout,tile"
        "ALT+SHIFT,c,setlayout,center_tile"
        "ALT+SHIFT,s,setlayout,scroller"

        # Movements
        "ALT+SHIFT,h,exchange_client,left"
        "ALT+SHIFT,j,exchange_client,down"
        "ALT+SHIFT,k,exchange_client,up"
        "ALT+SHIFT,l,exchange_client,right"
        "ALT+CTRL,n,switch_proportion_preset"
        "ALT+CTRL,m,switch_proportion_preset"

        # Tags: Hyprland-like Alt+number = view tag; Alt+Shift+number = move window to tag.
        "ALT,1,viewcrossmon,1,HDMI-A-3"
        "ALT,2,viewcrossmon,2,HDMI-A-3"
        "ALT,3,viewcrossmon,3,HDMI-A-3"
        "ALT,4,viewcrossmon,4,HDMI-A-3"
        "ALT,5,viewcrossmon,5,HDMI-A-4"
        "ALT,6,viewcrossmon,6,HDMI-A-4"
        "ALT,7,viewcrossmon,7,HDMI-A-4"
        "ALT,8,viewcrossmon,8,HDMI-A-3"
        "ALT,9,viewcrossmon,9,HDMI-A-3"
        "ALT+SHIFT,1,tagcrossmon,1,HDMI-A-3"
        "ALT+SHIFT,2,tagcrossmon,2,HDMI-A-3"
        "ALT+SHIFT,3,tagcrossmon,3,HDMI-A-3"
        "ALT+SHIFT,4,tagcrossmon,4,HDMI-A-3"
        "ALT+SHIFT,8,tagcrossmon,8,HDMI-A-3"
        "ALT+SHIFT,9,tagcrossmon,9,HDMI-A-3"
        "ALT+SHIFT,5,tagcrossmon,5,HDMI-A-4"
        "ALT+SHIFT,6,tagcrossmon,6,HDMI-A-4"
        "ALT+SHIFT,7,tagcrossmon,7,HDMI-A-4"

        # Named scratchpads (former Hyprland special workspaces).
        "ALT,E,toggle_named_scratchpad,none,editor-scratch,ghostty --title=editor-scratch"
        "ALT,M,toggle_named_scratchpad,none,btop-scratch,ghostty --title=btop-scratch -e btop"
        "ALT,Z,toggle_named_scratchpad,none,zotero-scratch,zotero"

        # Generic scratchpad fallback (send current window away).
        "ALT,Tab,minimized"
        "ALT+SHIFT,Tab,restore_minimized"

        # Screenshots.
        "ALT+CTRL,4,spawn_shell,grim -g \"$(slurp)\" - | satty --filename -"
        "ALT+CTRL,3,spawn_shell,grim -o \"$(mmsg -g -o | awk '$3 == 1 { print $1; exit }')\" - | satty --filename -"

        # Audio via WirePlumber; DMS observes PipeWire and shows OSD.
        "NONE,XF86AudioRaiseVolume,spawn,${pkgs.wireplumber}/bin/wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 3%+"
        "NONE,XF86AudioLowerVolume,spawn,${pkgs.wireplumber}/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 3%-"
        "NONE,XF86AudioMute,spawn,${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
        "NONE,XF86AudioMicMute,spawn,${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
        "NONE,XF86AudioNext,spawn,dms ipc call mpris next"
        "NONE,XF86AudioPrev,spawn,dms ipc call mpris previous"
        "NONE,XF86AudioStop,spawn,dms ipc call mpris playPause"
        "NONE,XF86MonBrightnessUp,spawn,dms ipc call brightness increment 5"
        "NONE,XF86MonBrightnessDown,spawn,dms ipc call brightness decrement 5"
      ];

      mousebind = [
        "ALT,btn_left,moveresize,curmove"
        "ALT,btn_right,moveresize,curresize"
      ];
    };

    # Let DMS Settings → Compositor own generated MangoWM fragments.
    # Use source-optional so first HM activation/login works before DMS creates files.
    # extraConfig = ''
    #   source-optional=~/.config/mango/dms/colors.conf
    #   source-optional=~/.config/mango/dms/layout.conf
    #   source-optional=~/.config/mango/dms/outputs.conf
    # '';

    autostart_sh = ''
      dms run &
      fcitx5 &
      wl-paste --watch cliphist store &
      swww-daemon &
    '';
  };
})
      ];
    };
}
