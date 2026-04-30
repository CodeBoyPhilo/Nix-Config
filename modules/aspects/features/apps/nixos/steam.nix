{ ... }:
{
  den.aspects.steam.nixos = { pkgs, ... }: {
    programs.gamemode.enable = true;
    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      gamescopeSession.enable = true;
      extraCompatPackages = with pkgs; [ mangohud ];
    };
    environment.systemPackages = [ pkgs.protonup-ng ];
    environment.sessionVariables.STEAM_EXTRA_COMPAT_TOOLS_PATHS = "/home/phil_oh/.steam/root/compatibilitytools.d";
  };
}
