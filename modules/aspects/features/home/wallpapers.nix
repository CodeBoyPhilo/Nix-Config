{ config, ... }:
let
  resources = config.philo.paths.resources;
in
{
  den.aspects.wallpapers.homeManager =
    { config, pkgs, ... }:
    {
      home.file."Pictures/Wallpapers" = {
        source = resources + "/wallpapers/linux";
        recursive = true;
      };
    };

  den.aspects.wallpapers.darwin = _:
    let
      wallpaper_path = resources + "/wallpapers/darwin/nature.png";
    in
    {
      homebrew.casks = [ "desktoppr" ];

      system.activationScripts.postActivation.text = ''
            echo "Setting wallpaper to ${wallpaper_path}..."
        		/usr/local/bin/desktoppr ${wallpaper_path}
      '';
    };
}
