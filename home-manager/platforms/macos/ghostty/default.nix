{ ... }:

{
  # use home-manager to manager the config, but install it using homebrew in nix-darwin
  # due to nixpkgs mark it as broken
  home.sessionPath = [
    "/Applications/Ghostty.app/Contents/MacOS"
  ];

  home.file = {
    ".config/ghostty/config.ghostty" = {
      source = ./config;
    };
    ".config/ghostty/themes" = {
      source = ./themes;
      recursive = true;
    };
  };

}
