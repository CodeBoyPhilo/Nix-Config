{ ... }:
{
  den.aspects.openwhispr.nixos =
    {
      config,
      inputs,
      lib,
      pkgs,
      username,
      ...
    }:
    let
      isSupported = pkgs.stdenv.hostPlatform.system == "x86_64-linux";
      openwhisprWithUnzip = pkgs.callPackage (inputs.openwhispr + "/nix/package.nix") {
        appimageTools = pkgs.appimageTools // {
          wrapType2 = args:
            pkgs.appimageTools.wrapType2 (args // {
              extraPkgs = appPkgs:
                (args.extraPkgs or (_: [ ])) appPkgs
                ++ [ appPkgs.unzip ];
            });
        };
      };
      cudaLibraryPath = lib.makeLibraryPath [
        pkgs.stdenv.cc.cc.lib
        pkgs.cudaPackages.cuda_cudart
        pkgs.cudaPackages.libcublas
        "/run/opengl-driver"
      ];
      linuxFastPasteShim = pkgs.writeShellScriptBin "linux-fast-paste" ''
        set -euo pipefail

        mode=ctrl_v
        media=false
        for arg in "$@"; do
          case "$arg" in
            --shift-insert) mode=shift_insert ;;
            --terminal) mode=ctrl_shift_v ;;
            --media-play-pause) media=true ;;
          esac
        done

        export YDOTOOL_SOCKET="''${YDOTOOL_SOCKET:-/run/ydotoold/socket}"
        ydotool=${lib.getExe pkgs.ydotool}

        if [ "$media" = true ]; then
          exec "$ydotool" key --key-delay=35 164:1 164:0
        fi

        active_window_prefers_terminal_paste() {
          local active_window_class
          active_window_class="$(${pkgs.hyprland}/bin/hyprctl activewindow -j 2>/dev/null |
            while IFS= read -r line; do
              case "$line" in
                *'"class"'*|*'"initialClass"'*) printf '%s\n' "$line" ;;
              esac
            done)" || return 1
          active_window_class="''${active_window_class,,}"
          case "$active_window_class" in
            *ghostty*|*kitty*|*alacritty*|*wezterm*|*foot*|*gnome-terminal*|*konsole*|*xterm*|*urxvt*|*rxvt*|*tilix*|*terminator*|*yakuake*)
              return 0
              ;;
          esac
          return 1
        }

        # Let wl-copy/Electron clipboard ownership settle and let OpenWhispr yield focus.
        ${pkgs.coreutils}/bin/sleep 0.18

        # OpenWhispr may classify Hyprland/Ghostty too early while its overlay is still active.
        # Re-check focused window after focus returns so terminal targets get Ctrl+Shift+V.
        if [ "$mode" = ctrl_v ] && active_window_prefers_terminal_paste; then
          mode=ctrl_shift_v
        fi

        case "$mode" in
          shift_insert)
            exec "$ydotool" key --key-delay=35 42:1 110:1 110:0 42:0
            ;;
          ctrl_shift_v)
            exec "$ydotool" key --key-delay=35 29:1 42:1 47:1 47:0 42:0 29:0
            ;;
          *)
            exec "$ydotool" key --key-delay=35 29:1 47:1 47:0 29:0
            ;;
        esac
      '';
      openwhisprPackage = pkgs.symlinkJoin {
        name = "openwhispr-${openwhisprWithUnzip.version or "wrapped"}";
        paths = [ openwhisprWithUnzip ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          rm $out/bin/openwhispr
          cp ${lib.getExe openwhisprWithUnzip} $out/bin/.openwhispr-bwrap
          chmod +w $out/bin/.openwhispr-bwrap

          init_path=$(grep -o '/nix/store/[^ ]*-openwhispr-[^ ]*-init' $out/bin/.openwhispr-bwrap | head -n1)
          extracted_path=$(grep -o '/nix/store/[^ ]*-openwhispr-[^ ]*-extracted' "$init_path" | head -n1)
          fast_paste_replacement='  "''${x11_args[@]}"
          --ro-bind ${lib.getExe linuxFastPasteShim} '"$extracted_path"'/resources/bin/linux-fast-paste'
          substituteInPlace $out/bin/.openwhispr-bwrap \
            --replace-fail '  "''${x11_args[@]}"' "$fast_paste_replacement"

          makeWrapper $out/bin/.openwhispr-bwrap $out/bin/openwhispr \
            --prefix LD_LIBRARY_PATH : ${lib.escapeShellArg cudaLibraryPath} \
            --set-default YDOTOOL_SOCKET /run/ydotoold/socket
        '';
      };
    in
    {
      config = lib.mkIf isSupported {
        environment.systemPackages = [ openwhisprPackage ];

        programs.ydotool.enable = true;
        hardware.uinput.enable = true;

        users.users = lib.genAttrs [ username ] (_: {
          extraGroups = [
            config.programs.ydotool.group
            "uinput"
          ];
        });
      };
    };
}
