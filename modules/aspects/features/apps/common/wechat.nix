{ ... }:
{
  den.aspects.wechat.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [
      "wechat"
      "wetype"
    ];
  };

  den.aspects.wechat.nixos = { lib, pkgs, ... }: {
    environment.systemPackages = [ pkgs.wechat ];
  };
}
