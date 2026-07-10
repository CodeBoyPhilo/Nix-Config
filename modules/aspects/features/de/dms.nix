{ ... }:
{
  den.aspects.dms.homeManager =
    { hostname, lib, ... }:
    {
      imports = lib.optionals (hostname == "lanix") [
        ({
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.dankMaterialShell.homeModules.dank-material-shell
  ];
  programs.dank-material-shell = {
    enable = true;

    systemd.enable = true;
    quickshell.package = pkgs.quickshell;

    # dgop isn't in nixpkgs stable; use our flake input.
    dgop.package = inputs.dgop.packages.${pkgs.stdenv.hostPlatform.system}.default;
    enableSystemMonitoring = true;
    enableAudioWavelength = true;
  };
})
      ]
        ++ lib.optionals (hostname == "lenix") [
          ({
  config,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.dankMaterialShell.homeModules.dank-material-shell
  ];
  programs.dank-material-shell = {
    enable = true;

    systemd.enable = true;
    quickshell.package = pkgs.quickshell;

    # dgop isn't in nixpkgs stable; use our flake input.
    dgop.package = inputs.dgop.packages.${pkgs.stdenv.hostPlatform.system}.default;
    enableSystemMonitoring = true;
    enableAudioWavelength = true;
  };
})
        ];
    };
}
