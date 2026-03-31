{ username, pkgs, ... }:
{
  homebrew = {
    casks = [ "chatgpt" ];
  };
	
	environment.shells = with pkgs; [ bash fish zsh ];

  programs.fish.enable = true;

  users.users.phil_oh = {
    uid = 501;
    shell = pkgs.fish;
  };

  users.knownUsers = [ "phil_oh" ];

}
