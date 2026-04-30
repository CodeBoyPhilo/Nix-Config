{ config, ... }:
let
  keys = config.philo.paths.keys;
in
{
  den.aspects.nixos-users.nixos =
    { hostname, pkgs, ... }:
    {
      users.users.phil_oh = {
        isNormalUser = true;
        description = "Philo Wu";
        extraGroups =
          if hostname == "lanix" then
            [
              "docker"
              "libvirtd"
              "networkmanager"
              "wheel"
            ]
          else
            [
              "networkmanager"
              "wheel"
            ];
        packages = with pkgs; [
          kdePackages.kate
          #  thunderbird
        ];
        shell = pkgs.fish;
        openssh.authorizedKeys.keys =
          if hostname == "lanix" then
            [
              (builtins.readFile (keys + "/lenix/id_ed25519.pub"))
              (builtins.readFile (keys + "/m1-mbp/id_ed25519.pub"))
              (builtins.readFile (keys + "/a18p-mbn/id_ed25519.pub"))
              (builtins.readFile (keys + "/ipad-pro/id_ed25519.pub"))
              (builtins.readFile (keys + "/ipad-air/id_ed25519.pub"))
            ]
          else
            [
              (builtins.readFile (keys + "/lanix/id_ed25519.pub"))
              (builtins.readFile (keys + "/m1-mbp/id_ed25519.pub"))
              (builtins.readFile (keys + "/ipad-pro/id_ed25519.pub"))
              (builtins.readFile (keys + "/ipad-air/id_ed25519.pub"))
            ];
      };
    };
}
