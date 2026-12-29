{
  description = "Philo's nix-darwin and Home Manager Configuration";
  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://vicinae.cachix.org"
      "https://cache.numtide.com"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc="
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };
  inputs = {
    fh.url = "https://flakehub.com/f/DeterminateSystems/fh/*";

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
    den.url = "github:denful/den";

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
    blink-cmp.url = "github:saghen/blink.cmp/v1";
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
    folia-spotify = {
      url = "path:/home/phil_oh/Projects/Creations/Folia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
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
    vicinae.url = "github:vicinaehq/vicinae";
    vicinae-extensions = {
      url = "github:vicinaehq/extensions";
    };
    gittype = {
      url = "github:unhappychoice/gittype";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    openplot = {
      url = "github:phira-ai/OpenPlot";
      inputs.nixpkgs.follows = "nixpkgs-prev";
    };
    handy.url = "github:cjpais/Handy";
    pix = {
      url = "git+https://github.com/CodeBoyPhilo/Pix.git?ref=main";
      # Lix rejects Pix's relative path lock; Hunk pins the same platforms.
      inputs.systems.follows = "hunk/systems";
    };
    hunk = {
      url = "github:modem-dev/hunk";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    herdr = {
      url = "github:ogulcancelik/herdr";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    llm-agents.url = "github:numtide/llm-agents.nix";
    work-louder-input = {
      url = "path:/home/phil_oh/Projects/Creations/Work-Louder-Input";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    claude-desktop = {
      url = "path:/home/phil_oh/Projects/Creations/Claude";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sine-nix = {
      url = "path:/home/phil_oh/Projects/Creations/Sine-Nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    codexbar = {
      url = "path:/home/phil_oh/Projects/Creations/CodexBar-Nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    tuxedo = {
      url = "path:/home/phil_oh/Projects/Creations/Tuxedo-Nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    immurok = {
      url = "path:/home/phil_oh/Projects/Creations/Immurock";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
