{ ... }:
{
  den.aspects.chatgpt = {
    darwin = _: {
      homebrew.casks = [ "chatgpt" ];
    };

    homeManager =
      {
        inputs,
        lib,
        pkgs,
        ...
      }:
      lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        home.packages = [
          (inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.chatgpt.override {
            commandLineArgs = "--xdg-portal-required-version=1";
          })
        ];
      };
  };
}
