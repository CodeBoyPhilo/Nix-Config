{ ... }:
{
  den.aspects.input-method.nixos =
    { pkgs, ... }:
    {
      i18n.inputMethod = {
        type = "fcitx5";
        enable = true;
        fcitx5.addons = with pkgs; [
          fcitx5-gtk # alternatively, kdePackages.fcitx5-qt
          qt6Packages.fcitx5-chinese-addons # table input method support
          (fcitx5-rime.override { rimeDataPkgs = [ rime-ice ]; })
          fcitx5-nord # a color theme
        ];
      };
      services.xserver.desktopManager.runXdgAutostartIfNone = true;
      i18n.inputMethod.fcitx5.waylandFrontend = true;

      environment.variables = {
        GTK_IM_MODULE = "fcitx";
        QT_IM_MODULE = "fcitx";
        XMODIFIERS = "@im=fcitx";
        INPUT_METHOD = "fcitx";
        SDL_IM_MODULE = "fcitx";
      };
    };

  den.aspects.input-method.homeManager = {
    xdg.dataFile."fcitx5/rime/default.custom.yaml".text = ''
      patch:
        __include: rime_ice_suggestion:/
        schema_list:
          - schema: rime_ice
    '';
  };
}
