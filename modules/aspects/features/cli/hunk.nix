{ ... }:
{
  den.aspects.hunk.homeManager =
    { inputs, ... }:
    {
      imports = [
        inputs.hunk.homeManagerModules.default
        {
          programs.hunk = {
            enable = true;
            enableGitIntegration = true;
            settings = {
              theme = "catppuccin-mocha";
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
