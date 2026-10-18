{ ... }:
{
  den.aspects.wechat.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [
      "wechat"
      "wetype"
    ];
  };

  den.aspects.wechat.nixos =
    { inputs, pkgs, ... }:
    let
      # ponytail: vendor URL is mutable; return to pkgs.wechat once its Linux build supports portals.
      wechat =
        if pkgs.stdenv.hostPlatform.isx86_64 then
          pkgs.callPackage (inputs.nixpkgs-latest + "/pkgs/by-name/we/wechat/linux.nix") {
            inherit (pkgs.wechat) pname meta;
            version = "4.1.13.26";
            src = pkgs.fetchurl {
              url = "https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage";
              hash = "sha256-RSYYC8qYASh5FZmvEi/0eVACpXFaUQ9qZUgOK+aHQkQ=";
            };
          }
        else
          pkgs.wechat;
    in
    {
      environment.systemPackages = [
        (pkgs.symlinkJoin {
          name = "wechat-${wechat.version}";
          paths = [ wechat ];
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
