{ ... }:
{
  metadata = {
    name = "channels";
    description = "Select a television channel";
    requirements = [
      "tv"
      "bat"
      "fd"
    ];
  };
  source = {
    command =
      "fd -e toml -t f -t l -d 1 . \"$"
      + "{XDG_CONFIG_HOME:-$HOME/.config}/television/cable\" "
      + "-x basename {} .toml";
    shell = "bash";
  };
  preview.command =
    "bat -pn --color always "
    + "$"
    + "{XDG_CONFIG_HOME:-$HOME/.config}/television/cable/"
    + "**"
    + "/{}.toml";
  keybindings.enter = "actions:channel-enter";
  actions.channel-enter = {
    description = "Enter a television channel";
    command = "tv {}";
    mode = "execute";
  };
}
