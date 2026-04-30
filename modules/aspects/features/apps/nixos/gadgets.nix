{ ... }:
{
  den.aspects.gadgets.nixos = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      wakatime-cli
      comma
      peaclock
      asciiquarium-transparent
    ];
  };
}
