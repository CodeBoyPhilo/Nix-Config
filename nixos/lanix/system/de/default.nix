{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  # Portal backend definitions are filtered by UseIn. Upstream wlr.portal does
  # not list Mango, so xdg-desktop-portal hides ScreenCast even when the wlr
  # backend is running. Ship only a high-priority patched definition; keep the
  # normal xdg-desktop-portal-wlr package/service from NixOS.
  mangoWlrPortalDefinition = lib.hiPrio (pkgs.runCommand "mango-wlr-portal-definition" { } ''
    mkdir -p $out/share/xdg-desktop-portal/portals
    substitute ${pkgs.xdg-desktop-portal-wlr}/share/xdg-desktop-portal/portals/wlr.portal \
      $out/share/xdg-desktop-portal/portals/wlr.portal \
      --replace-fail 'UseIn=wlroots;sway;Wayfire;river;phosh;Hyprland;' \
                     'UseIn=mango;wlroots;sway;Wayfire;river;phosh;Hyprland;'
  '');
in
{
  imports = [ inputs.mango.nixosModules.mango ];

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  services.desktopManager.plasma6.enable = true;
  programs.hyprland = {
    enable = true;
    # withUWSM = true;
    # xwayland.enable = true;
  };

  programs.mango.enable = true;

  # MangoWM screen sharing uses xdg-desktop-portal-wlr. Keep portal
  # selection explicit because Mango's upstream portal fragment has had
  # stale/misnamed entries.
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.mango = lib.mkForce {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
      "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
      "org.freedesktop.impl.portal.Inhibit" = [ "gtk" ];
      "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
    };
  };

  environment.systemPackages = [ mangoWlrPortalDefinition ];

  systemd.user.services = {
    # User HM/profile environment can point NIX_XDG_DESKTOP_PORTAL_DIR at a
    # portal dir missing wlr/gtk. Force system portal dir for frontend only.
    xdg-desktop-portal.environment.NIX_XDG_DESKTOP_PORTAL_DIR =
      "/run/current-system/sw/share/xdg-desktop-portal/portals";

    # xdg-desktop-portal-wlr is D-Bus activatable, but Mango docs note it may
    # not always start on demand. Tie it to Mango only; Hyprland must use
    # xdg-desktop-portal-hyprland for ScreenCast.
    xdg-desktop-portal-wlr.wantedBy = [ "mango-session.target" ];
  };
}
