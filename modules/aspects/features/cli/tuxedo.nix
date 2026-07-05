{ ... }:
{
  den.aspects.tuxedo.homeManager =
    { inputs, hostname, pkgs, ... }:
    if hostname == "lanix" then
      {
        home.packages = [
          inputs.tuxedo.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];

        programs.fish.shellAliases.t = "tuxedo";

        # Point Tuxedo at the todo.txt directory (it reads $TODO_DIR).
        programs.fish.shellInit = ''
          set -gx TODO_DIR /home/phil_oh/Documents/Todo
        '';
      }
    else
      { };
}
