{
  inputs,
  pkgs,
  pkgs-latest,
  ...
}:
{
  home.packages = [
    pkgs-latest.pi-coding-agent
    inputs.pix.packages.${pkgs.system}.pix
    inputs.pix.packages.${pkgs.system}.sync-pix-config
  ];

}
