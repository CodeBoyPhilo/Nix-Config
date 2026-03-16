{ config, pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
  };
  users.users.phil_oh.extraGroups = [
    "docker"
    "libvirtd"
  ];

  hardware.nvidia-container-toolkit.enable = true;

  environment.systemPackages = [ pkgs.distrobox ];

  virtualisation.libvirtd.enable = true;

  boot.extraModprobeConfig = ''
    options kvm_intel nested=1
    options kvm_intel emulate_invalid_guest_state=0
    options kvm ignore_msrs=1
  '';
}
