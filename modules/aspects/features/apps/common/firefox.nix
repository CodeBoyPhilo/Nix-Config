{ ... }:
{
  den.aspects.firefox.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [
      "firefox"
      "google-chrome"
    ];
  };

  den.aspects.firefox.nixos = { lib, pkgs, ... }: {
    environment.systemPackages = [ pkgs.firefox ];
    programs.firefox.enable = true;
  };
}
