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
        imports = [ inputs.codex-desktop-linux.nixosModules.default ];

        programs.codexDesktopLinux = {
          enable = true;
          cliPackage = pkgs.codex;
          linuxFeatures = [ "frameless-titlebar" ];
        };
      }
    else
      { };
}
