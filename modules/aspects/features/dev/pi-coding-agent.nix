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
        imports = [ inputs.pix.homeManagerModules.cognee ];
        home.packages = [
          inputs.pix.packages.${pkgs.stdenv.hostPlatform.system}.pix
          inputs.pix.packages.${pkgs.stdenv.hostPlatform.system}.sync-pix-config
        ];
        services.pix.cognee = {
          enable = true;
          systemd.enable = true;
          stateDir = "${config.home.homeDirectory}/.local/share/pix-cognee";
          environmentFile = "${config.home.homeDirectory}/.config/pix/cognee.env";
          manageEnvironmentFile = true;
          dataset = "agent_sessions";
          port = 8011;
          secrets.openaiApiKeyFile = config.sops.secrets."api_keys/openai_general".path;
          extraEnvironment = { };
        };
      }
    else
      { };
}
