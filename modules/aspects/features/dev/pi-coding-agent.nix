{ ... }:
{
  den.aspects.pi-coding-agent.homeManager =
    {
      hostname,
      inputs,
      pkgs,
      ...
    }:
    if hostname == "lanix" then
    {
      home.packages = [
        pkgs.pi-coding-agent
        inputs.pix.packages.${pkgs.system}.pix
        inputs.pix.packages.${pkgs.system}.sync-pix-config
      ];

    }
    else
      { };
}
