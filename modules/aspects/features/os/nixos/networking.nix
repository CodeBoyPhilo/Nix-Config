{ ... }:
{
  den.aspects.networking.nixos =
    { hostname, pkgs, ... }:
    {
      networking.hostName = hostname;
      networking.networkmanager.enable = true;
      networking.firewall = {
        enable = true;
        allowedTCPPorts =
          if hostname == "lanix" then
            [
              22
              53317
            ]
          else
            [ 22 ];
      };

      environment.systemPackages =
        if hostname == "lenix" then
          [ pkgs.networkmanagerapplet ]
        else
          [ ];
    };
}
