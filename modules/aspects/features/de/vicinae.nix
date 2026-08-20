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
          programs.vicinae = {
            enable = true;

            systemd = {
              enable = true;
              autoStart = true;
              target = "graphical-session.target";
              environment = {
                GSETTINGS_SCHEMA_DIR = "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";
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
