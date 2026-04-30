{ ... }:
{
  den.aspects.db.nixos = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.sqlitebrowser ];
  };
}
