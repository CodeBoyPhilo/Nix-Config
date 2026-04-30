{ ... }:
{
  den.aspects.nixos-security.nixos =
    { hostname, lib, pkgs, ... }:
    lib.mkIf (hostname == "lenix") {
      security.polkit.enable = true;
      environment.systemPackages = [
        pkgs.hyprpolkitagent
        pkgs.lxqt.lxqt-policykit
      ];
    };
}
