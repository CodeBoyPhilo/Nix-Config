{
  config,
  pkgs,
  inputs,
  ...
}:
{
  home.packages = [
    inputs.gittype.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
