{ ... }:
{
  den.aspects.codex-desktop.nixos =
    {
      hostname,
      inputs,
      pkgs,
      ...
    }:
    if hostname == "lanix" then
      {
        environment.systemPackages = [
          inputs.codex-desktop.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
      }
    else
      { };
}
