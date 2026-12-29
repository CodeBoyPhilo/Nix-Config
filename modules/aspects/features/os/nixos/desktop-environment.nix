{ ... }:
{
  den.aspects.desktop-environment.nixos =
    {
      hostname,
      inputs,
      lib,
      pkgs,
      ...
    }:
    let
      mangoWlrPortalDefinition = lib.hiPrio (pkgs.runCommand "mango-wlr-portal-definition" { } ''
        mkdir -p $out/share/xdg-desktop-portal/portals
        substitute ${pkgs.xdg-desktop-portal-wlr}/share/xdg-desktop-portal/portals/wlr.portal \
          $out/share/xdg-desktop-portal/portals/wlr.portal \
          --replace-fail 'UseIn=wlroots;sway;Wayfire;river;phosh;Hyprland;' \
                         'UseIn=mango;wlroots;sway;Wayfire;river;phosh;Hyprland;'
      '');
      base = {
        imports = lib.optionals (hostname == "lanix") [
          inputs.mango.nixosModules.mango
        ];

        services.displayManager.sddm = {
          enable = true;
          wayland.enable = true;
        };

        services.desktopManager.plasma6.enable = true;
        programs.hyprland.enable = true;

        xdg.portal = {
          enable = true;
          extraPortals = [
            pkgs.xdg-desktop-portal-gtk
            pkgs.xdg-desktop-portal-termfilechooser
          ];
          config.hyprland = {
            default = [ "hyprland" "gtk" ];
            "org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
          };
        };
      };
      lanix = lib.optionalAttrs (hostname == "lanix") {
        programs.mango.enable = true;

        # Home Manager starts the keyring; NixOS unlocks it at password login.
        services.gnome.gnome-keyring.enable = true;

        xdg.portal = {
          config.mango = lib.mkForce {
            default = [ "gtk" ];
            "org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
            "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
            "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
            "org.freedesktop.impl.portal.Inhibit" = [ "gtk" ];
            "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
          };
        };

        environment.systemPackages = [ mangoWlrPortalDefinition ];

        systemd.user.services = {
          xdg-desktop-portal.environment.NIX_XDG_DESKTOP_PORTAL_DIR =
            "/run/current-system/sw/share/xdg-desktop-portal/portals";

          xdg-desktop-portal-wlr.wantedBy = [ "mango-session.target" ];
        };
      };
    in
    lib.recursiveUpdate base lanix;
}
