{ ... }:
{
  den.aspects.claude-desktop.homeManager =
    { inputs, hostname, pkgs, ... }:
    if hostname == "lanix" then
      let
        claudeDesktop = inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.claude.overrideAttrs (old: {
          postInstall = (old.postInstall or "") + ''
            rm -f $out/bin/claude
          '';
        });
      in
      {
        home.packages = [ claudeDesktop ];
      }
    else
      { };
}
