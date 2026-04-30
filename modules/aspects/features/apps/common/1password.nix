{ ... }:
{
  den.aspects."1password".darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [ "1password" ];
  };

  den.aspects."1password".nixos = { ... }: {
    programs._1password.enable = true;
    programs._1password-gui = {
      enable = true;
      polkitPolicyOwners = [ "phil_oh" ];
    };
  };
}
