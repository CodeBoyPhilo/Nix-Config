{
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

    # dgop isn't in nixpkgs stable; use our flake input.
    dgop.package = inputs.dgop.packages.${pkgs.stdenv.hostPlatform.system}.default;
    enableSystemMonitoring = true;
    enableAudioWavelength = true;
  };
}
