{ ... }:
{
  den.aspects.herdr.homeManager =
    {
      inputs,
      hostname,
      pkgs,
      ...
    }:
    let
      herdr = inputs.herdr.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    if hostname == "a18p-mbn" then
      { home.packages = [ herdr ]; }
    else if hostname == "lanix" then
      let
        herdrWithCodexMicroLibraries = pkgs.symlinkJoin {
          name = "herdr-with-codex-micro-libraries";
          paths = [ herdr ];
          nativeBuildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/herdr \
              --prefix LD_LIBRARY_PATH : ${
                pkgs.lib.makeLibraryPath [
                  pkgs.systemd
                  pkgs.libusb1
                ]
              }
          '';
        };
      in
      {
        home.packages = [ herdrWithCodexMicroLibraries ];
      }
    else
      { };
}
