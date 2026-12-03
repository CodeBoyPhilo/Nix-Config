{ den, ... }:
{
  den.aspects.lanix = {
    includes = [
      den.aspects.nixos-system
      den.aspects.nixos-desktop
      den.aspects.nixos-apps
    ];

    nixos = { inputs, pkgs, ... }: {
      imports = [ inputs.immurok.nixosModules.default ];

      services.immurok = {
        enable = true;
        pamServices = [ "sudo" "polkit-1" ];
      };

      hardware.keyboard.zsa.enable = true;

      networking.networkmanager.plugins = [ pkgs.networkmanager-openconnect ];

      environment.systemPackages = [
        pkgs.openconnect
        pkgs.networkmanagerapplet
        pkgs.keymapp
        # Hyprland already starts lxqt-policykit-agent in exec-once.
        pkgs.lxqt.lxqt-policykit
        pkgs.zip
      ];
    };
  };
}
