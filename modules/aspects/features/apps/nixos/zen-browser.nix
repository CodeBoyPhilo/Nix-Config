{ ... }:
{
  den.aspects.zen-browser.nixos =
    {
      inputs,
      lib,
      pkgs,
      ...
    }:
    let
      extension = shortId: guid: {
        name = guid;
        value = {
          install_url = "https://addons.mozilla.org/en-US/firefox/downloads/latest/${shortId}/latest.xpi";
          installation_mode = "normal_installed";
        };
      };

      prefs = {
        "layout.css.devPixelsPerPx" = "1.5";
      };

      extensions = [
        (extension "catppuccin-web-file-icons" "{bbb880ce-43c9-47ae-b746-c3e0096c5b76}")
        (extension "wakatimes" "addons@wakatime.com")
        (extension "1password-x-password-manager" "{d634138d-c276-4fc8-924b-40a0ea21d284}")
      ];
    in
    {
      environment.systemPackages = [
        (pkgs.wrapFirefox
          inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.zen-browser-unwrapped
          {
            extraPrefs = lib.concatLines (
              lib.mapAttrsToList (
                name: value: "lockPref(${lib.strings.toJSON name}, ${lib.strings.toJSON value});"
              ) prefs
            );

            extraPolicies = {
              DisableTelemetry = true;
              DisableFirefoxStudies = true;
              DisablePocket = true;

              ExtensionSettings = builtins.listToAttrs extensions;

              SearchEngines = {
                Default = "ddg";
                Add = [
                  {
                    Name = "NixOS Packages";
                    URLTemplate = "https://search.nixos.org/packages?query={searchTerms}";
                    Alias = "@np";
                  }
                ];
              };
            };
          }
        )
      ];
    };
}
