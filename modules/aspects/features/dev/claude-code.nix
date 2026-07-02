{ ... }:
{
  den.aspects.claude-code.homeManager =
    { hostname, pkgs, ... }:
    if hostname == "lanix" then
      let
        claudeCodeWithoutAnthropicApiKey = pkgs.symlinkJoin {
          name = "claude-code-without-anthropic-api-key";
          paths = [ pkgs.claude-code ];
          buildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/claude --unset ANTHROPIC_API_KEY
          '';
        };
      in
      {
        programs.claude-code = {
          enable = true;
          package = claudeCodeWithoutAnthropicApiKey;
        };
      }
    else
      { };
}
