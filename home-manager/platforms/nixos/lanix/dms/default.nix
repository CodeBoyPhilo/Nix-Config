{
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

    # DMS starts from MangoWM autostart_sh.
    systemd.enable = false;

    # dgop isn't in nixpkgs stable; use our flake input.
    dgop.package = inputs.dgop.packages.${pkgs.stdenv.hostPlatform.system}.default;
    enableSystemMonitoring = true;
    enableAudioWavelength = true;
  };
}
