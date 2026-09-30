{ inputs, lib, ... }:
{
  options.philo.nixpkgs.mkLatestOverlay = lib.mkOption {
    type = lib.types.raw;
    readOnly = true;
    description = "Overlay factory for packages pinned to latest/previous nixpkgs channels.";
  };

  config.philo.nixpkgs.mkLatestOverlay =
    system:
    let
      pkgs-latest = import inputs.nixpkgs-latest {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-prev = import inputs.nixpkgs-prev {
        inherit system;
        config.allowUnfree = true;
      };
    in
    final: prev: {
      cudaPackages = prev.cudaPackages_12_8;
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (_: pythonPrev: {
          # ponytail: temporary Nixpkgs regression; remove when 0.34.2 docs snapshots pass.
          inline-snapshot = pythonPrev.inline-snapshot.overridePythonAttrs (old: {
            disabledTestPaths = (old.disabledTestPaths or [ ]) ++ [ "tests/test_docs.py" ];
          });
        })
      ];
      atuin = pkgs-latest.atuin;
      opencode = pkgs-latest.opencode;
      opencode-desktop = pkgs-latest.opencode-desktop;
      codex = pkgs-latest.codex;
      claude-code = pkgs-latest.claude-code;
      pi-coding-agent = pkgs-latest.pi-coding-agent;
      yazi = pkgs-latest.yazi;
      bun = pkgs-latest.bun;
      wechat = pkgs-latest.wechat;
      zoom-us = pkgs-prev.zoom-us;
      _1password = pkgs-prev._1password;
    };
}
