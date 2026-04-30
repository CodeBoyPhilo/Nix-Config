{ ... }:
{
  den.aspects.libreoffice.nixos = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.libreoffice-qt6-fresh ];
  };
}
