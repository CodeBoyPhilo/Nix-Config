{ ... }:
{
  den.aspects.handy = {
    nixos =
      {
        hostname,
        inputs,
        pkgs,
        ...
      }:
      if hostname == "lanix" then
        {
          environment.systemPackages = [
            inputs.handy.packages.${pkgs.stdenv.hostPlatform.system}.default
            pkgs.wtype
            pkgs.wl-clipboard
          ];

          # crates.io rejects curl's default user agent with HTTP 403.
          nix.envVars.NIX_CURL_FLAGS = "--user-agent Nixpkgs/fetchurl";
        }
      else
        { };

    homeManager =
      {
        config,
        hostname,
        inputs,
        lib,
        pkgs,
        ...
      }:
      if hostname == "lanix" then
        let
          paste = pkgs.writeShellApplication {
            name = "handy-paste";
            runtimeInputs = with pkgs; [
              coreutils
              hyprland
              jq
              wl-clipboard
              wtype
              xdotool
            ];
            text = builtins.readFile ../../../../../resources/handy/paste.sh;
          };
          scriptPath = "${config.home.homeDirectory}/.local/bin/handy-paste";
          configurePaste = pkgs.writeShellApplication {
            name = "handy-configure-paste";
            runtimeInputs = with pkgs; [ coreutils jq ];
            text = ''
              store=${lib.escapeShellArg "${config.xdg.dataHome}/com.pais.handy/settings_store.json"}
              # Leave first-run onboarding to Handy if no settings exist yet.
              [[ -f "$store" ]] || exit 0
              backup="$store.before-external-paste"
              [[ -e "$backup" ]] || cp -p -- "$store" "$backup"
              tmp=$(mktemp "$store.XXXXXX")
              trap 'rm -f -- "$tmp"' EXIT
              jq --arg script ${lib.escapeShellArg scriptPath} '
                .settings.paste_method = "external_script"
                | .settings.external_script_path = $script
              ' "$store" > "$tmp"
              chmod --reference="$store" "$tmp"
              mv -- "$tmp" "$store"
            '';
          };
        in
        {
          imports = [ inputs.handy.homeManagerModules.default ];
          services.handy.enable = true;
          home.file.".local/bin/handy-paste".source = "${paste}/bin/handy-paste";
          systemd.user.services.handy.Service = {
            ExecStartPre = "${configurePaste}/bin/handy-configure-paste";
            ExecStart = lib.mkForce "${config.services.handy.package}/bin/handy --start-hidden";
          };
        }
      else
        { };
  };
}
