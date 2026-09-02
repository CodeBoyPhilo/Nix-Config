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
        ...
      }:
      if hostname == "lanix" then
        {
          imports = [ inputs.handy.homeManagerModules.default ];
          services.handy.enable = true;
          systemd.user.services.handy.Service.ExecStart =
            lib.mkForce "${config.services.handy.package}/bin/handy --start-hidden";
        }
      else
        { };
  };
}
