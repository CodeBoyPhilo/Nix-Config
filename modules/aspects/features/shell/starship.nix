{ ... }:
{
  den.aspects.starship.homeManager =
    {
      config,
      hostname,
      pkgs,
      lib,
      ...
    }:
    let
      useMaple = hostname != "lanix";
      stylix = config.lib.stylix.colors.withHashtag;
      paletteName = if useMaple then "maple" else "stylix";
      colors =
        if useMaple then
          {
            overlay = "#44444b";
            love = "#edabab";
            gold = "#eecfa0";
            rose = "#f0c0a8";
            pine = "#8fc7ff";
            foam = "#a1e8e5";
            iris = "#d2ccff";
          }
        else
          {
            overlay = stylix.base02;
            love = stylix.base08;
            gold = stylix.base09;
            rose = stylix.base0A;
            pine = stylix.base0B;
            foam = stylix.base0C;
            iris = stylix.base0D;
          };
    in
    {
      home.packages = with pkgs; [
        starship
      ];

      programs.starship = {
        enable = true;
        enableZshIntegration = true;
        enableBashIntegration = false;
        enableFishIntegration = true;
        enableTransience = true;
        settings = {
          add_newline = true;
          palette = paletteName;
          palettes.${paletteName} = colors;
          format = lib.concatStrings [
            "$directory"
            "$\{custom.git_branch\}"
            "$\{custom.jj_bookmark\}"
            "$git_status"
            "$os"
            "$hostname"
            "$nix_shell"
            "$\{custom.activated_python\}"
            "$\{custom.sudo_session\}"
            "$fill"
            "$cmd_duration"
            "$line_break"
            "$conda"
            "$python"
            "$character"
          ];

          directory = {
            style = "bold fg:pine";
            repo_root_style = "bold fg:pine";
            format = "[$path ]($style)";
            truncation_length = 3;
            truncation_symbol = ".../";
            truncate_to_repo = false;
            repo_root_format = "[󰏗 $repo_root]( $repo_root_style)[$path ]($repo_root_style)";
          };

          git_branch = {
            style = "bold fg:foam";
            symbol = " ";
            format = "[$symbol$branch]($style)";
            disabled = true;
          };

          git_status = {
            style = "bold fg:love";
            modified = "M";
            deleted = "D";
            format = "([$all_status$ahead_behind]($style) )";
          };

          os = {
            format = "[($name) ]($style)";
            style = "bold iris";
            disabled = false;
          };

          hostname = {
            ssh_only = false;
            format = "[$hostname]($style) ";
            style = "bold italic iris";
            aliases = {
              "PhiloWu-M1MacBookPro" = "m1-mbp";
            };
            disabled = false;
          };

          cmd_duration = {
            min_time = 500;
            style = "fg:overlay";
            format = " [ $duration]($style)";
            show_notifications = false;
          };

          fill.symbol = " ";

          conda = {
            style = "pine";
            symbol = "";
            format = "[$environment ]($style)";
          };

          python = {
            style = "pine";
            symbol = "";
            version_format = "$major.$minor";
            format = "[($virtualenv) ]($style)";
            pyenv_version_name = false;
            pyenv_prefix = "";
            detect_files = [ ];
            detect_extensions = [ ];
          };

          nix_shell = {
            disabled = false;
            impure_msg = "[ ](bold pine)";
            pure_msg = "[ ](bold pine)";
            unknown_msg = "[ ](bold foam)";
            format = "$state";
          };

          custom = {
            activated_python = {
              style = "pine";
              when = "command -v python >/dev/null 2>&1";
              symbol = " ";
              format = "[$symbol]($style)";
            };
            sudo_session = {
              style = "love";
              when = ''test "$EUID" -eq 0'';
              # command = "echo 󰌾 ";
              symbol = "󰌾 ";
              format = "[$symbol]($style)";
            };
            git_branch = {
              when = true;
              command = "jj root >/dev/null 2>&1 || starship module git_branch | sed 's/\\x1b\\[[0-9;]*m//g'";
              description = "Only show git_branch if we're not in a jj repo";
              style = "bold fg:foam";
            };
            jj_bookmark = {
              ignore_timeout = true;
              description = "The current jj change id and bookmark";
              when = "jj root";
              command = ''
                jj log --revisions 'heads(::@ & bookmarks())' --no-graph --ignore-working-copy --color never --limit 1 --template '
                  separate(" ",
                    bookmarks,
                  )
                ' | sed 's/\\x1b\\[[0-9;]*m//g'
                				'';
              symbol = " ";
              style = "bold fg:foam";
              format = "[$symbol$output ]($style)";
            };

          };

          character = {
            success_symbol = "[󰊠 ](bold iris)";
            error_symbol = "[󰧵 ](bold love)";
            vimcmd_symbol = "[󱙝 ](bold iris)";
            vimcmd_replace_symbol = "[󱙝 ](bold rose)";
            vimcmd_replace_one_symbol = "[󱙝 ](bold rose)";
            vimcmd_visual_symbol = "[󱙝 ](bold gold)";
          };

          line_break.disabled = false;
        };
      };
    }
;
}
