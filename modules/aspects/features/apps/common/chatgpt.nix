{ ... }:
{
  den.aspects.chatgpt = {
    darwin = _: {
      homebrew.casks = [ "chatgpt" ];
    };

    homeManager =
      { inputs, lib, pkgs, ... }:
      lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        home.packages = [
          inputs.chatgpt-desktop.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
      };
  };
}
