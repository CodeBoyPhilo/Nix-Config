{ ... }:
{
  den.aspects.pi-coding-agent.homeManager =
    {
      hostname,
      inputs,
      pkgs,
      config,
      ...
    }:
    if hostname == "lanix" then
      {
        imports = [ inputs.pix.homeManagerModules.agentmemory ];
        home.packages = [
          inputs.pix.packages.${pkgs.stdenv.hostPlatform.system}.pix
          inputs.pix.packages.${pkgs.stdenv.hostPlatform.system}.sync-pix-config
        ];
        services.pix.agentmemory = {
          systemd.enable = true;

          graphExtraction.enable = true;
          consolidation.enable = true;
          autoCompress.enable = false;
          injectContext.enable = false;

          stateDir = "${config.home.homeDirectory}/.agentmemory";
          environmentFile = "${config.home.homeDirectory}/.agentmemory/.env";
          manageEnvironmentFile = true;

          port = 3111;
          secrets = {
            anthropicApiKeyFile = config.sops.secrets."api_keys/claude_general".path;
            openaiApiKeyFile = config.sops.secrets."api_keys/openai_general".path;
          };
          extraEnvironment = { };
        };
      }
    else
      { };
}
