{ config, inputs, ... }:
let
  inherit (config.philo.meta) username stateVersion;
  inherit (config.philo.nixpkgs) mkLatestOverlay;
  hosts = {
    lanix = {
      hostname = "lanix";
      platform = "x86_64-linux";
      home = true;
      nixos = true;
      darwin = false;
      nixvim = "full";
    };
    lenix = {
      hostname = "lenix";
      platform = "x86_64-linux";
      home = true;
      nixos = true;
      darwin = false;
      nixvim = "full";
    };
    m1-mbp = {
      hostname = "m1-mbp";
      platform = "aarch64-darwin";
      home = true;
      nixos = false;
      darwin = true;
      nixvim = "full";
    };
    a18p-mbn = {
      hostname = "a18p-mbn";
      platform = "aarch64-darwin";
      home = true;
      nixos = false;
      darwin = true;
      nixvim = "full";
    };
  };

  mkNixOS = host: { modules }:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs stateVersion username;
        hostname = host.hostname;
        platform = host.platform;
      };
      modules = [
        {
          nixpkgs.config.allowUnfree = true;
          nixpkgs.overlays = [ (mkLatestOverlay host.platform) ];
        }
      ] ++ modules;
    };

  mkDarwin = host: { modules }:
    inputs.nix-darwin.lib.darwinSystem {
      specialArgs = {
        inherit inputs username;
        hostname = host.hostname;
        platform = host.platform;
      };
      modules = [
        {
          nixpkgs.config.allowUnfree = true;
          nixpkgs.overlays = [ (mkLatestOverlay host.platform) ];
        }
      ] ++ modules;
    };

  mkHome = host:
    let
      nixvimConfig =
        if host.nixvim == "minimal" then inputs.my-minimal-nixvim-config else inputs.my-nixvim-config;
      pkgs = import inputs.nixpkgs {
        system = host.platform;
        config.allowUnfree = true;
        overlays = [ (mkLatestOverlay host.platform) ];
      };
    in
    {
      inherit pkgs;
      instantiate = { pkgs, modules }:
        inputs.home-manager.lib.homeManagerConfiguration {
          inherit pkgs modules;
          extraSpecialArgs = {
            inherit inputs stateVersion username;
            hostname = host.hostname;
            platform = host.platform;
            my-nixvim-config = nixvimConfig;
          };
        };
    };
in
{
  den.hosts.x86_64-linux = {
    lanix.instantiate = mkNixOS hosts.lanix;
    lenix.instantiate = mkNixOS hosts.lenix;
  };

  den.hosts.aarch64-darwin = {
    m1-mbp.instantiate = mkDarwin hosts.m1-mbp;
    a18p-mbn.instantiate = mkDarwin hosts.a18p-mbn;
  };

  den.homes.x86_64-linux = {
    "phil_oh@lanix" = mkHome hosts.lanix;
    "phil_oh@lenix" = mkHome hosts.lenix;
  };

  den.homes.aarch64-darwin = {
    "phil_oh@m1-mbp" = mkHome hosts.m1-mbp;
    "phil_oh@a18p-mbn" = mkHome hosts.a18p-mbn;
  };
}
