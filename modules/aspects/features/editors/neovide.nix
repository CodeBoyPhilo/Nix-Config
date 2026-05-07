{ ... }:
{
  den.aspects.neovide.homeManager =
    {
      config,
      hostname,
      pkgs,
      platform,
      ...
    }:
    if true then
      let
        fontSize = if hostname == "lenix" then 15 else 19;
        neovidePackage = pkgs.neovide;
        # if (builtins.match ".*-darwin" platform != null) then
        #   pkgs.neovide
        # else
        #   (pkgs.writeShellScriptBin "neovide-with-avante" ''
        #     export AVANTE_ANTHROPIC_API_KEY="$(cat ${config.sops.secrets."api_keys/avante_anthropic".path})"
        #     export AVANTE_OPENAI_API_KEY="$(cat ${config.sops.secrets."api_keys/avante_openai".path})"
        #     export AVANTE_GEMINI_API_KEY="$(cat ${config.sops.secrets."api_keys/avante_gemini".path})"
        #     exec ${pkgs.neovide}/bin/neovide "$@"
        #   '');
      in
      {
        home.packages = [ neovidePackage ];

        programs.neovide = {
          enable = true;
          settings = {
            frame = "none";
            font = {
              normal = [ "Maple Mono NF CN" ];
              size = fontSize;
            };
            maximized = true;
          };
        };

        programs.zsh.shellAliases.nv = "neovide";

        programs.fish.shellAliases =
          if (builtins.match ".*-linux" platform != null) then { nv = "neovide"; } else { };
      }
    else
      { };
}
