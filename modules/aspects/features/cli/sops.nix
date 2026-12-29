{ config, ... }:
let
  secretsFile = config.philo.paths.secretsFile;
in
{
  den.aspects.sops.homeManager =
    { config, inputs, pkgs, ... }:
    if true then
      {
        imports = [ inputs.sops-nix.homeManagerModules.sops ];

        home.packages = with pkgs; [ sops ];

        sops = {
          defaultSopsFile = secretsFile;
          validateSopsFiles = false;

          age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";

          secrets = {
            "private_keys/lanix".path = "${config.home.homeDirectory}/.ssh/lanix_ed25519";
            "private_keys/m1-mbp".path = "${config.home.homeDirectory}/.ssh/m1-mbp_ed25519";
            "private_keys/lanix-borg".path = "${config.home.homeDirectory}/.ssh/lanix-borg_ed25519";
            "api_keys/opencode".path = "${config.home.homeDirectory}/.config/api/opencode.txt";
            "api_keys/claude_general".path = "${config.home.homeDirectory}/.config/api/claude_general.txt";
            "api_keys/openai_general".path = "${config.home.homeDirectory}/.config/api/openai_general.txt";
            "api_keys/morph".path = "${config.home.homeDirectory}/.config/api/morph.txt";
            "api_keys/linkup".path = "${config.home.homeDirectory}/.config/api/linkup.txt";
            "api_keys/openrouter".path = "${config.home.homeDirectory}/.config/api/openrouter.txt";
            "api_keys/runpod".path = "${config.home.homeDirectory}/.config/api/runpod.txt";
          };
        };
      }
    else
      { };
}
