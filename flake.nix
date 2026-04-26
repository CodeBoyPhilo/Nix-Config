{
  description = "Philo's nix-darwin and Home Manager Configuration";
  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };
  inputs = {
    fh.url = "https://flakehub.com/f/DeterminateSystems/fh/*";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-latest.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-prev.url = "github:nixos/nixpkgs/d6c71932130818840fc8fe9509cf50be8c64634f";

    nix-darwin.url = "github:LnL7/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    nix-homebrew.url = "github:zhaofengli-wip/nix-homebrew";
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };
    homebrew-bundle = {
      url = "github:homebrew/homebrew-bundle";
      flake = false;
    };

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    blink-cmp = {
      url = "github:saghen/blink.cmp";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    my-nixvim-config = {
      url = "github:codeboyphilo/nixvim-config";
      # # url = "path:/Users/phil_oh/.config/nixvim";
      # url = "path:/home/phil_oh/.config/nixvim"; # local path for testing

      inputs.nixpkgs.follows = "nixpkgs";
      inputs.nixvim.follows = "nixvim";
      inputs.blink-cmp.follows = "blink-cmp";
    };

    my-minimal-nixvim-config = {
      url = "github:codeboyphilo/nixvim-config/minimal";
      # url = "path:/Users/phil_oh/.config/nixvim";
      # url = "path:/home/phil_oh/.config/nixvim"; # local path for testing

      inputs.nixpkgs.follows = "nixpkgs";
      inputs.nixvim.follows = "nixvim";
      inputs.blink-cmp.follows = "blink-cmp";
    };

    sops-nix.url = "github:Mic92/sops-nix";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-colors.url = "github:misterio77/nix-colors";
    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dgop = {
      url = "github:AvengeMedia/dgop";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    phira = {
      url = "github:phira-ai/Phira";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    dankMaterialShell = {
      url = "github:AvengeMedia/DankMaterialShell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mango = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    gittype = {
      url = "github:unhappychoice/gittype";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    openplot = {
      url = "github:phira-ai/OpenPlot";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    pix = {
      url = "path:/home/phil_oh/Projects/Creations/Pix";
    };
  };
  outputs =
    {
      self,
      nix-darwin,
      nixpkgs,
      nixpkgs-latest,
      nixpkgs-prev,
      nix-homebrew,
      ...
    }@inputs:
    let
      inherit (self) outputs;
      stateVersion = "25.05";

      mkLatestOverlay =
        system:
        let
          pkgs-latest = import nixpkgs-latest {
            inherit system;
            config.allowUnfree = true;
          };
          pkgs-prev = import nixpkgs-prev {
            inherit system;
            config.allowUnfree = true;
          };
        in
        final: prev: {
          opencode = pkgs-latest.opencode;
          opencode-desktop = pkgs-latest.opencode-desktop;
          codex = pkgs-latest.codex;
          claude-code = pkgs-latest.claude-code;
          pi-coding-agent = pkgs-latest.pi-coding-agent;
          yazi = pkgs-latest.yazi;
          zoom-us = pkgs-prev.zoom-us;
          _1password = pkgs-prev._1password;
        };

      helper = import ./lib {
        inherit
          inputs
          outputs
          stateVersion
          mkLatestOverlay
          ;
      };

    in
    {
      homeConfigurations = {
        # MacBooks
        "phil_oh@m1-mbp" = helper.mkHome {
          hostname = "m1-mbp";
          platform = "aarch64-darwin";
        };
        "phil_oh@a18p-mbn" = helper.mkHome {
          hostname = "a18p-mbn";
          platform = "aarch64-darwin";
        };
        # VMs
        "phil_oh@vm" = helper.mkHome {
          hostname = "vm";
          platform = "aarch64-linux";
        };
        # Linux
        "phil_oh@kubulabu" = helper.mkHome {
          hostname = "kubulabu";
          platform = "x86_64-linux";
        };
        "phil_oh@lanix" = helper.mkHome {
          hostname = "lanix";
          platform = "x86_64-linux";
        };
        "phil_oh@lenix" = helper.mkHome {
          hostname = "lenix";
          platform = "x86_64-linux";
        };
      };

      nixosConfigurations = {
        lanix = helper.mkNixOS {
          hostname = "lanix";
          platform = "x86_64-linux";
        };

        lenix = helper.mkNixOS {
          hostname = "lenix";
          platform = "x86_64-linux";
        };
      };

      darwinConfigurations = {
        m1-mbp = helper.mkDarwin {
          hostname = "m1-mbp";
          platform = "aarch64-darwin";
        };
        a18p-mbn = helper.mkDarwin {
          hostname = "a18p-mbn";
          platform = "aarch64-darwin";
        };
      };
    };
}
