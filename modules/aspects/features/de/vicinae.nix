{ ... }:
{
  den.aspects.vicinae.homeManager =
    {
      hostname,
      inputs,
      lib,
      pkgs,
      ...
    }:
    {
      imports = lib.optionals (hostname == "lanix" || hostname == "lenix") [
        inputs.vicinae.homeManagerModules.default
        {
          services.vicinae = {
            enable = true;

            systemd = {
              enable = true;
              autoStart = true;
              target = "graphical-session.target";
              environment = {
                QT_QPA_PLATFORM = "wayland";
              };
            };
            extensions = with inputs.vicinae-extensions.packages.${pkgs.stdenv.hostPlatform.system}; [
              color-converter
              nix
            ];
          };
        }
      ];
    };
}
