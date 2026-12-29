{ ... }:
{
  den.aspects.pi-coding-agent.homeManager =
    {
      hostname,
      inputs,
      pkgs,
      ...
    }:
    if hostname == "lanix" || hostname == "a18p-mbn" then
      {
        home.packages = [
          inputs.pix.packages.${pkgs.stdenv.hostPlatform.system}.pix
          inputs.pix.packages.${pkgs.stdenv.hostPlatform.system}.sync-pix-config
        ];
      }
    else
      { };
}
