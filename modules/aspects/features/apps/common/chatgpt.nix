{ ... }:
{
  den.aspects.chatgpt = {
    darwin = _: {
      homebrew.casks = [ "chatgpt" ];
    };

    homeManager =
      {
        hostname,
        inputs,
        lib,
        pkgs,
        ...
      }:
      lib.mkIf (pkgs.stdenv.hostPlatform.isLinux && hostname != "lanix") {
        home.packages = [
          inputs.chatgpt-desktop.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
      };
  };
}
