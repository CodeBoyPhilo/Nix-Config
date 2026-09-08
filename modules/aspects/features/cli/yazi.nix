{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.yazi.homeManager =
    {
      config,
      hostname,
      pkgs,
      ...
    }:
    {
      home.packages = with pkgs; [
        yazi
      ];

      stylix.targets.yazi.enable = false;

      home.file = {
        ".config/yazi/theme.toml" =
          if hostname == "lanix" then
            {
              text = ''
                [flavor]
                dark = "rose-pine-moon"
              '';
            }
          else
            {
              source = resources + "/yazi/catppuccin-mocha-blue.toml";
            };
        ".config/yazi/flavors/rose-pine-moon.yazi" = {
          source = resources + "/yazi/flavors/rose-pine-moon.yazi";
          recursive = true;
        };
        ".config/yazi/Catppuccin-Mocha.tmTheme" = {
          source = resources + "/yazi/Catppuccin-Mocha.tmTheme";
        };
        ".config/yazi/plugins/remote-open.yazi/main.lua" = {
          text = ''
            --- @since 26.1.22
            --- @sync entry

            local function is_sftp_file(url)
            	return tostring(url):match("^sftp://") ~= nil
            end

            local function selected_sftp_urls(tab)
            	if #tab.selected == 0 and tab.mode.is_normal then
            		return nil
            	end

            	local urls = {}
            	for _, url in pairs(tab.selected) do
            		if not is_sftp_file(url) then
            			return nil
            		end
            		urls[#urls + 1] = Url(url)
            	end

            	return #urls > 0 and urls or nil
            end

            return {
            	entry = function()
            		local tab = cx.active

            		local urls = selected_sftp_urls(tab)
            		if urls then
            			urls.open = true
            			ya.emit("download", urls)
            			return
            		end

            		local hovered = tab.current.hovered
            		if hovered and not hovered.cha.is_dir and is_sftp_file(hovered.url) then
            			ya.emit("download", { Url(hovered.url), open = true })
            			return
            		end

            		ya.emit("open", {})
            	end,
            }
          '';
        };
        ".config/yazi/vfs.toml" = {
          source = resources + "/yazi/vfs.toml";
        };
      };

      programs.yazi = {
        enable = true;
        enableZshIntegration = true;
        enableFishIntegration = true;
        shellWrapperName = "y";

        plugins = {
          "jump-to-char" = pkgs.yaziPlugins.jump-to-char;
        };

        initLua = resources + "/yazi/init.lua";

        settings = {
          mgr = {
            ratio = [
              2
              4
              3
            ];
            sort_by = "mtime";
            sort_sensitive = false;
            sort_reverse = true;
            sort_dir_first = true;
            sort_translit = false;
            linemode = "mtime";
            show_hidden = false;
            show_symlink = true;
          };
          preview = {
            wrap = "no";
            tab_size = 2;
            max_width = 600;
            max_height = 900;
            cache_dir = "";
            image_delay = 30;
            image_filter = "triangle";
            image_quality = 75;
            sixel_fraction = 15;
            ueberzug_scale = 1;
            ueberzug_offset = [
              0
              0
              0
              0
            ];
          };
          tasks = {
            micro_workers = 10;
            macro_workers = 10;
            bizarre_retry = 3;
            image_alloc = 536870912;
            image_bound = [
              0
              0
            ];
            suppress_preload = true;
          };
          edit = [
            {
              run = "${pkgs.neovim}/bin/nvim %s";
              block = true;
            }
          ];
          open = {
            prepend_rules = [
              {
                mime = "image/*";
                use = "satty";
              }
            ];
          };
          opener = {
            satty = [
              {
                run = "satty --filename %s1";
                orphan = true;
                block = false;
              }
            ];
          };
        };
        keymap = {
          mgr = {
            prepend_keymap = [
              {
                on = [
                  "g"
                  "D"
                ];
                run = "cd ~/Documents/";
                desc = "Go to Documents";
              }
              {
                on = [
                  "g"
                  "N"
                ];
                run = "cd ~/nix-config/";
                desc = "Go to Nix-Config dir";
              }
              {
                on = [
                  "g"
                  "n"
                ];
                run = "cd ~/.config/nixvim/";
                desc = "Go to Nixvim Config dir";
              }
              {
                on = [
                  "g"
                  "P"
                ];
                run = "cd ~/Projects/";
                desc = "Go to Projects";
              }
              {
                on = [ "f" ];
                run = "plugin jump-to-char";
                desc = "Jump to char";
              }
              {
                on = [ "o" ];
                run = "plugin remote-open";
                desc = "Open remote files via internal download";
              }
              {
                on = [
                  "g"
                  "s"
                ];
                run = "cd sftp://gadi-dm//scratch/tu00/pw0345/";
                desc = "Go to Gadi scratch";
              }
              {
                on = [
                  "g"
                  "1"
                ];
                run = "cd sftp://v1/";
                desc = "Go to vast 1";
              }
              {
                on = [
                  "g"
                  "2"
                ];
                run = "cd sftp://v2/";
                desc = "Go to vast 2";
              }
              {
                on = [
                  "g"
                  "3"
                ];
                run = "cd sftp://v3/";
                desc = "Go to vast 3";
              }
              {
                on = [
                  "g"
                  "4"
                ];
                run = "cd sftp://v4/";
                desc = "Go to vast 4";
              }
            ];
          };
        };
      };
    }
;
}
