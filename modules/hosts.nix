{ den, lib, ... }:
{
  den.schema.user.classes = lib.mkDefault [ ];

  den.default = {
    nixos.system.stateVersion = lib.mkDefault "25.05";
    darwin.system.stateVersion = lib.mkDefault 6;
    homeManager.home.stateVersion = lib.mkDefault "25.05";
  };

  den.hosts.x86_64-linux = {
    lanix = {
      aspect = den.aspects.lanix;
      users.phil_oh.aspect = den.aspects.phil_oh-linux;
    };
    lenix = {
      aspect = den.aspects.lenix;
      users.phil_oh.aspect = den.aspects.phil_oh-linux;
    };
  };

  den.hosts.aarch64-darwin = {
    m1-mbp.aspect = den.aspects.m1-mbp;
    a18p-mbn.aspect = den.aspects.a18p-mbn;
  };

  den.homes.x86_64-linux = {
    "phil_oh@lanix".aspect = den.aspects.phil_oh-linux;
    "phil_oh@lenix".aspect = den.aspects.phil_oh-linux;
  };

  den.homes.aarch64-darwin = {
    "phil_oh@m1-mbp".aspect = den.aspects.phil_oh-darwin;
    "phil_oh@a18p-mbn".aspect = den.aspects.phil_oh-darwin;
  };
}
