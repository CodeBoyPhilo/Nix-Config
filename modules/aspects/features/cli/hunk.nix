{ ... }:
{
  den.aspects.hunk.homeManager =
    { hostname, inputs, ... }:
    {
      imports = [
        inputs.hunk.homeManagerModules.default
        {
          programs.hunk = {
            enable = true;
            enableGitIntegration = true;
            settings = {
              theme = if hostname == "lanix" then "rose-pine-moon" else "catppuccin-mocha";
              hunk_headers = false;
              mode = "auto";
              line_numbers = true;
              vcs = "jj";
              watch = true;
              wrap_lines = true;
              agent_notes = true;
            };
          };
        }
      ];
    };
}
