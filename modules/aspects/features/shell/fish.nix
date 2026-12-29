{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.fish.homeManager =
    {
      config,
      pkgs,
      username,
      hostname,
      ...
    }:
    {
      home.packages = with pkgs; [
        fish
      ];

      home.file = {
        ".config/fish/themes" = {
          source = resources + "/fish/themes";
          recursive = true;
        };
      };

      programs.fish = {
        enable = true;
        binds = {
          "ctrl-e".command = "edit_command_buffer";
        };
        shellAliases = {
          c = "clear";
          h = "hunk show";
          pi = "pix";
        };
        interactiveShellInit = ''
                    ${
                      if hostname == "lanix" then
                        ''fish_config theme choose "rose-pine-moon"''
                      else
                        ''fish_config theme choose --color-theme=dark "maple-dark"''
                    }

                    function fish_greeting
                    	if set -q NVIM
                    			return
                    	end

                    	fastfetch
                    	echo 
                    end

                    function clear
              	       command clear
          	       
              	       if set -q NVIM
              	       		return
              	       end

              	       fish_greeting
                    end

                    function starship_transient_prompt_func
              	      starship module character
                    end
        '';
        shellInit = ''
          set --global fish_key_bindings fish_vi_key_bindings

          ${
            if hostname != "vm" then
              ''
                set -gx MORPH_API_KEY (cat ${config.sops.secrets."api_keys/morph".path})
                set -gx LINKUP_API_KEY (cat ${config.sops.secrets."api_keys/linkup".path})
                set -gx OPENCODE_API_KEY (cat ${config.sops.secrets."api_keys/opencode".path})
                set -gx OPENAI_API_KEY (cat ${config.sops.secrets."api_keys/openai_general".path})
                set -gx ANTHROPIC_API_KEY (cat ${config.sops.secrets."api_keys/claude_general".path})
                set -gx RUNPOD_API_KEY (cat ${config.sops.secrets."api_keys/runpod".path})
              ''
            else
              ""
          }
        '';
        shellInitLast = ''
          # Atuin 18.18.1 only binds its AI shortcut in Fish's default map.
          bind --mode insert "?" _atuin_ai_question_mark
        '';
        plugins = [
          {
            name = "autopair";
            src = pkgs.fishPlugins.autopair.src;
          }
        ];
      };
      programs.zoxide = {
        enable = true;
        enableFishIntegration = true;
      };
    };
}
