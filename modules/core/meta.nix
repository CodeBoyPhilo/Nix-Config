{ lib, ... }:
{
  options.philo.meta = {
    username = lib.mkOption {
      type = lib.types.str;
      default = "phil_oh";
      description = "Primary username for Home Manager, NixOS, and Darwin outputs.";
    };

    stateVersion = lib.mkOption {
      type = lib.types.str;
      default = "25.05";
      description = "Home Manager and NixOS state version.";
    };

    darwinStateVersion = lib.mkOption {
      type = lib.types.int;
      default = 6;
      description = "nix-darwin state version.";
    };
  };
}
