{ ... }:
{
  den.aspects.darwin-user.darwin =
    { pkgs, username, ... }:
    {
      environment.shells = with pkgs; [ bash fish zsh ];

      programs.fish.enable = true;

      users.users.${username} = {
        uid = 501;
        shell = pkgs.fish;
      };

      users.knownUsers = [ username ];
    };
}
