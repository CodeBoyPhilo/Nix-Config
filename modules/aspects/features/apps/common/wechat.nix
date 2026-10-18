{ ... }:
{
  den.aspects.wechat.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [
      "wechat"
      "wetype"
    ];
  };

  den.aspects.wechat.nixos = { pkgs, ... }: {
    environment.systemPackages = [
      (pkgs.symlinkJoin {
        name = "wechat-${pkgs.wechat.version}";
        paths = [ pkgs.wechat ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/wechat \
            --set LANG zh_CN.UTF-8 \
            --set LC_ALL zh_CN.UTF-8 \
            --set QT_QPA_PLATFORMTHEME xdgdesktopportal
        '';
      })
    ];
  };
}
