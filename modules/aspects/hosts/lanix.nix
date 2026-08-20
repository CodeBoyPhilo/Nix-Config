{ den, ... }:
{
  den.aspects.lanix = {
    includes = [
      den.aspects.nixos-system
      den.aspects.nixos-desktop
      den.aspects.nixos-apps
    ];

    nixos = { inputs, pkgs, ... }: {
      environment.systemPackages = [
        inputs.localbg.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
  };
}
