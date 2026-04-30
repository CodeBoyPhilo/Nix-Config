{ lib, ... }:
{
  options.philo.paths = {
    resources = lib.mkOption {
      type = lib.types.path;
      description = "Repository static resources directory.";
    };

    keys = lib.mkOption {
      type = lib.types.path;
      description = "Repository public SSH keys directory.";
    };

    secretsFile = lib.mkOption {
      type = lib.types.path;
      description = "Repository SOPS secrets file.";
    };
  };

  config.philo.paths = {
    resources = ../../resources;
    keys = ../../keys;
    secretsFile = ../../secrets.yaml;
  };
}
