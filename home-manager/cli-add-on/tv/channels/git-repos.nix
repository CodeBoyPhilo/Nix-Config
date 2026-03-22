{ ... }:
{
  metadata = {
    name = "git-repos";
    requirements = [
      "fd"
      "git"
    ];
    description = ''
      A channel to select from git repositories on your local machine.

      This channel uses `fd` to find directories that contain a `.git` subdirectory, and then allows you to preview the git log of the selected repository.
    '';
  };
  source = {
    command = ''
      fd -g .git -H -t d -d 10 --prune "$HOME/Projects" "$HOME/Documents" "$HOME/Templates" "$HOME/.config" "$HOME/nix-config" -E '.local' -E '.cache' -E '.venv' -E '.direnv' -E 'node_modules' -E '.wine' -E '.wine-battlenet' -E 'Library' -E 'Application Support' --exec dirname '{}'
    '';
    display = "{split:/:-1}";
  };
  preview.command = "cd '{}'; git log -n 200 --pretty=medium --all --graph --color";
  keybindings = {
    enter = "actions:cd";
    ctrl-e = "actions:edit";
  };
  actions.cd = {
    description = "Open a new shell in the selected repository";
    command = "cd '{}'";
    mode = "execute";
  };
  actions.edit = {
    description = "Open the repository in editor";
    command = "\${EDITOR:-vim} '{}'";
    shell = "bash";
    mode = "execute";
  };
}
