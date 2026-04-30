{ config, inputs, lib, ... }:
let
  pkgs = import inputs.nixpkgs {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };

  evalCheck = name: text:
    pkgs.runCommand name { } ''
      cat > $out <<'CHECK'
      ${text}
      CHECK
    '';

  homes = lib.concatMapAttrs (_system: homesForSystem: homesForSystem) config.den.homes;
  nixosHosts = config.den.hosts.x86_64-linux or { };
  darwinHosts = config.den.hosts.aarch64-darwin or { };

  homeChecks = lib.mapAttrs' (name: home:
    lib.nameValuePair "home-${home.hostName or name}" (evalCheck "check-home-${home.hostName or name}" ''
      ${config.flake.homeConfigurations.${name}.activationPackage.drvPath}
    '')
  ) homes;

  nixosChecks = lib.mapAttrs' (name: _host:
    lib.nameValuePair "nixos-${name}" (evalCheck "check-nixos-${name}" ''
      ${config.flake.nixosConfigurations.${name}.config.system.build.toplevel.drvPath}
    '')
  ) nixosHosts;

  darwinChecks = lib.mapAttrs' (name: _host:
    lib.nameValuePair "darwin-${name}" (evalCheck "check-darwin-${name}" ''
      ${config.flake.darwinConfigurations.${name}.config.system.build.toplevel.drvPath}
    '')
  ) darwinHosts;
in
{
  flake.checks.x86_64-linux = homeChecks // nixosChecks // darwinChecks;
}
