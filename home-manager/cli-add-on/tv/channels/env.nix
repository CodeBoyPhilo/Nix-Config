{ ... }:
{
  metadata = {
    name = "env";
    description = "A channel to select from environment variables";
  };
  source = {
    command = "printenv | sort";
    display = "{split:=:0}";
    output = "{split:=:1..}";
    no_sort = true;
  };
  preview.command = "echo '{split:=:1..}'";
  ui = {
    layout = "landscape";
    preview_panel = {
      size = 60;
      header = "{split:=:0}";
    };
  };
  keybindings.shortcut = "f3";
  actions.name = {
    description = "Output the variable name instead of the value";
    command = "echo '{split:=:0}'";
    mode = "execute";
  };
}
