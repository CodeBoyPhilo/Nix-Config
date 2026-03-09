{ inputs, pkgs, ... }:
{
  imports = [ inputs.phira.homeManagerModules.default ];

  programs.opencode = {
    enable = true;
    settings = {
      "$schema" = "https://opencode.ai/config.json";
      default_agent = "phira";
      permission = {
        "*" = "allow";
        bash = "allow";
        edit = "ask";
      };
      theme = "maple";
      plugin = [
        "opencode-antigravity-auth@latest"
      ];
      mcp = {
        context7 = {
          type = "remote";
          url = "https://mcp.context7.com/mcp";
        };
        morph-mcp = {
          type = "local";
          command = [
            "npx"
            "-y"
            "@morphllm/morphmcp"
          ];
          environment = {
            "MORPH_API_KEY" = "{env:MORPH_API_KEY}";
            "ENABLED_TOOLS" = "warpgrep_codebase_search";
          };
        };
        openplot = {
          type = "local";
          command = [
            "openplot"
            "mcp"
          ];
        };
      };
      agent = {
        plot-fixer = {
          description = "Handles one OpenPlot feedback-to-script fix iteration using MCP tools only";
          mode = "subagent";
          hidden = true;
          prompt = "When fixing plots, call openplot MCP tools directly and never run shell commands named openplot_*. Always read python_interpreter from openplot_get_plot_context and only use Python standard library plus packages marked available. For raster-region annotations, treat attached crop images as authoritative scope and resolve ambiguous wording locally to what is visible in the selected crop unless the feedback explicitly requests global edits.";
          tools = {
            "openplot_*" = true;
            "bash" = false;
            "read" = true;
            "glob" = true;
            "grep" = true;
            "edit" = true;
            "write" = true;
          };
          permission = {
            bash = "deny";
          };
        };
      };
      command = {
        plot-fix = {
          description = "Run one OpenPlot fix iteration";
          agent = "plot-fixer";
          subtask = false;
          template = "Call MCP tools in this order: (1) openplot_get_pending_feedback_with_images, (2) openplot_get_pending_feedback, (3) openplot_get_plot_context. If step (1) fails, continue with step (2). Use target_annotation_id from openplot_get_pending_feedback as the FIFO annotation to address. Read python_interpreter from openplot_get_plot_context and only use Python standard library plus packages marked available in python_interpreter.available_packages. Then update the plotting script to address exactly that one pending annotation and call openplot_submit_updated_script with the complete updated script and annotation_id=target_annotation_id. For raster-region feedback, use the crop image as primary grounding and apply ambiguous references (e.g., \"this\", \"these\", \"each line\") only to elements visible in that selected region unless the feedback explicitly requests global edits. Never execute shell commands named openplot_*; these are MCP tools.";
        };
      };
      provider = {
        google = {
          models = {
            "antigravity-gemini-3-pro" = {
              name = "Gemini 3 Pro (Antigravity)";
              limit = {
                context = 1048576;
                output = 65535;
              };
              modalities = {
                input = [
                  "text"
                  "image"
                  "pdf"
                ];
                output = [ "text" ];
              };
              variants = {
                low = {
                  thinkingLevel = "low";
                };
                high = {
                  thinkingLevel = "high";
                };
              };
            };

            "antigravity-gemini-3.1-pro" = {
              name = "Gemini 3.1 Pro (Antigravity)";
              limit = {
                context = 1048576;
                output = 65535;
              };
              modalities = {
                input = [
                  "text"
                  "image"
                  "pdf"
                ];
                output = [ "text" ];
              };
              variants = {
                low = {
                  thinkingLevel = "low";
                };
                high = {
                  thinkingLevel = "high";
                };
              };
            };

            "antigravity-gemini-3-flash" = {
              name = "Gemini 3 Flash (Antigravity)";
              limit = {
                context = 1048576;
                output = 65536;
              };
              modalities = {
                input = [
                  "text"
                  "image"
                  "pdf"
                ];
                output = [ "text" ];
              };
              variants = {
                minimal = {
                  thinkingLevel = "minimal";
                };
                low = {
                  thinkingLevel = "low";
                };
                medium = {
                  thinkingLevel = "medium";
                };
                high = {
                  thinkingLevel = "high";
                };
              };
            };

            "antigravity-claude-sonnet-4-6" = {
              name = "Claude Sonnet 4.6 (Antigravity)";
              limit = {
                context = 200000;
                output = 64000;
              };
              modalities = {
                input = [
                  "text"
                  "image"
                  "pdf"
                ];
                output = [ "text" ];
              };
            };

            "antigravity-claude-opus-4-6-thinking" = {
              name = "Claude Opus 4.6 Thinking (Antigravity)";
              limit = {
                context = 200000;
                output = 64000;
              };
              modalities = {
                input = [
                  "text"
                  "image"
                  "pdf"
                ];
                output = [ "text" ];
              };
              variants = {
                low = {
                  thinkingConfig = {
                    thinkingBudget = 8192;
                  };
                };
                max = {
                  thinkingConfig = {
                    thinkingBudget = 32768;
                  };
                };
              };
            };

            "gemini-2.5-flash" = {
              name = "Gemini 2.5 Flash (Gemini CLI)";
              limit = {
                context = 1048576;
                output = 65536;
              };
              modalities = {
                input = [
                  "text"
                  "image"
                  "pdf"
                ];
                output = [ "text" ];
              };
            };

            "gemini-2.5-pro" = {
              name = "Gemini 2.5 Pro (Gemini CLI)";
              limit = {
                context = 1048576;
                output = 65536;
              };
              modalities = {
                input = [
                  "text"
                  "image"
                  "pdf"
                ];
                output = [ "text" ];
              };
            };

          };
        };
      };
    };
  };

  programs.phira = {
    enable = true;
  };

  home.packages = with pkgs; [
    opencode-desktop
    inputs.openplot.packages.${pkgs.system}.openplot
  ];

  home.file = {
    ".config/opencode/plugins" = {
      source = ./plugins;
      recursive = true;
    };
    ".config/opencode/themes/maple.json" = {
      source = ./maple.json;
    };
  };
}
