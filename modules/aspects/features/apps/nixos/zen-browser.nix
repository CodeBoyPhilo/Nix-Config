{ ... }:
{
  den.aspects.zen-browser.nixos =
    {
      inputs,
      lib,
      pkgs,
      username,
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

      zenProfilePath = ".zen/waupnak9.default";

      zenUserChromeCss = pkgs.writeText "zen-userChrome.css" ''
        /* Local Zen UI overrides loaded after Nebula. */
        @import url("nebula/chrome.css");

        zen-workspace {
          color: rgba(255, 255, 255, 1) !important;
          --tab-selected-textcolor: rgba(255, 255, 255, 1) !important;
        }

        .tabbrowser-tab .tab-label {
          color: rgba(255, 255, 255, 1) !important;
          display: block !important;
          opacity: 1 !important;
        }

        .zen-current-workspace-indicator-name {
          color: rgba(255, 255, 255, 1) !important;
        }

        #urlbar-input {
          color: rgba(255, 255, 255, 1) !important;
        }

        #preferences-button {
          color: rgba(255, 255, 255, 1) !important;
        }

        #zen-expand-sidebar-button {
          color: rgba(255, 255, 255, 1) !important;
        }

        #back-button {
          color: rgba(255, 255, 255, 1) !important;
        }

        #forward-button {
          color: rgba(255, 255, 255, 1) !important;
        }

        #reload-button {
          color: rgba(255, 255, 255, 1) !important;
        }
      '';

      zenLegacyUserJs = pkgs.writeText "zen-user-js-legacy-cleanup" ''
        // Enable profile chrome CSS overrides.
        user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
      '';

      prefs = {
        "layout.css.devPixelsPerPx" = "1.5";
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "zen.widget.linux.transparency" = true;
        "widget.use-xdg-desktop-portal.file-picker" = 1;
      };

      extensions = [
        (extension "catppuccin-web-file-icons" "{bbb880ce-43c9-47ae-b746-c3e0096c5b76}")
        (extension "wakatimes" "addons@wakatime.com")
        (extension "1password-x-password-manager" "{d634138d-c276-4fc8-924b-40a0ea21d284}")
      ];
    in
    {
      imports = [ inputs.sine-nix.nixosModules.default ];

      programs.sine = {
        enable = true;
        user = username;
        mods = [
          "Nebula"
        ];

        browsers = {
          zen = {
            enable = true;
            profilePath = zenProfilePath;
            unwrappedPackage = inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.zen-browser-unwrapped;
            wrapFirefoxArgs = {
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
            };
          };

          firefox.enable = false;
        };
      };

      system.activationScripts.zenUserChrome = {
        deps = [
          "users"
          "sineProfile"
        ];
        text = ''
          target=${lib.escapeShellArg "/home/${username}/${zenProfilePath}"}
          rm -f "$target/chrome/userChrome.css"
          install -m 0644 -o ${lib.escapeShellArg username} -g users ${zenUserChromeCss} "$target/chrome/sine-mods/Nebula/userChrome.css"

          if [ -f "$target/user.js" ] && ${pkgs.diffutils}/bin/cmp -s "$target/user.js" ${zenLegacyUserJs}; then
            rm -f "$target/user.js"
            echo "Removed old imperative Zen user.js"
          fi

          echo "Installed Zen overrides after Nebula"
        '';
      };
    };
}
