{
  inputs,
  outputs,
  stateVersion,
  mkLatestOverlay,
  ...
}:
{
  # Helper function for generating home-manager configs
  mkHome =
    {
      hostname,
      username ? "phil_oh",
      platform ? "aarch64-darwin",
    }:
    let
      isDarwin = hostname == "m1-mbp" || hostname == "intel-mbp";
      isVM = hostname == "vm";
      isNixOS = hostname == "lanix" || hostname == "lenix";

      nixvimConfig = if isVM then inputs.my-minimal-nixvim-config else inputs.my-nixvim-config;

      nixvimSpecialArgs = {
        inputs = {
          nixpkgs = inputs.nixpkgs;
          nixvim = inputs.nixvim;
          blink-cmp = inputs.blink-cmp;
          self = nixvimConfig;
        };
        self = nixvimConfig;
      };

      pkgs-latest = import inputs.nixpkgs-latest {
        system = platform;
        config.allowUnfree = true;
      };

    in
    inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = import inputs.nixpkgs {
        system = platform;
        config.allowUnfree = true;
        overlays = [ (mkLatestOverlay platform) ];
      };
      extraSpecialArgs = {
        inherit
          inputs
          outputs
          hostname
          platform
          username
          stateVersion
          isDarwin
          isVM
          isNixOS
          pkgs-latest
          ;
        my-nixvim-config = nixvimConfig;
        inherit nixvimSpecialArgs;
      };
      modules = [ ../home-manager ];
    };

  mkNixOS =
    {
      hostname,
      username ? "phil_oh",
      platform ? "x86_64-linux",
    }:
    let
      isVM = false;
      pkgs-latest = import inputs.nixpkgs-latest {
        system = platform;
        config.allowUnfree = true;
      };
    in
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit
          inputs
          outputs
          hostname
          platform
          username
          stateVersion
          isVM
          pkgs-latest
          ;
      };
      modules = [
        {
          nixpkgs.config.allowUnfree = true;
          nixpkgs.overlays = [ (mkLatestOverlay platform) ];
        }
        ../nixos
      ];
    };

  mkDarwin =
    {
      hostname,
      username ? "phil_oh",
      platform ? "aarch64-darwin",
    }:
    let
      isVM = false;
      pkgs-latest = import inputs.nixpkgs-latest {
        system = platform;
        config.allowUnfree = true;
      };
    in
    inputs.nix-darwin.lib.darwinSystem {
      specialArgs = {
        inherit
          inputs
          outputs
          hostname
          platform
          username
          isVM
          pkgs-latest
          ;
      };
      modules = [
        {
          nixpkgs.config.allowUnfree = true;
          nixpkgs.overlays = [ (mkLatestOverlay platform) ];
        }
        ../nix-darwin
      ];
    };

  forAllSystems = inputs.nixpkgs.lib.genAttrs [
    "aarch64-linux"
    "x86_64-linux"
    "aarch64-darwin"
    "x86_64-darwin"
  ];
}
