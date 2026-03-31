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
      source = ./themes;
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
    };
    interactiveShellInit = ''
      fish_config theme choose "maple-dark"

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
      ${
        if hostname != "vm" then
          ''
            set -gx AVANTE_ANTHROPIC_API_KEY (cat ${config.sops.secrets."api_keys/avante_anthropic".path})
            set -gx AVANTE_OPENAI_API_KEY (cat ${config.sops.secrets."api_keys/avante_openai".path})
            set -gx AVANTE_GEMINI_API_KEY (cat ${config.sops.secrets."api_keys/avante_gemini".path})
            set -gx MORPH_API_KEY (cat ${config.sops.secrets."api_keys/morph".path})
            set -gx OPENAI_API_KEY (cat ${config.sops.secrets."api_keys/openai_general".path})
          ''
        else
          ""
      }
    '';
    shellInitLast = ''
      set --global fish_key_bindings fish_vi_key_bindings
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
}
