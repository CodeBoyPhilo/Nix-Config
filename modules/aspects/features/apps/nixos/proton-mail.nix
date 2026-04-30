{ ... }:
{
  den.aspects.proton-mail.nixos = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      protonmail-bridge
      protonmail-bridge-gui
      protonmail-desktop
      electron-mail
    ];
  };
}
