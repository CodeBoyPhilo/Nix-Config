{ ... }:
{
  den.aspects.virtualisation.nixos =
    { hostname, lib, pkgs, ... }:
    lib.mkIf (hostname == "lanix") {
      virtualisation.docker = {
        enable = true;
      };
      hardware.nvidia-container-toolkit.enable = true;

      programs.singularity = {
        enable = true;
        package = pkgs.apptainer;
        enableSuid = false;
      };

      environment.systemPackages = [ pkgs.distrobox ];

      virtualisation.libvirtd.enable = true;

      boot.extraModprobeConfig = ''
        options kvm_intel nested=1
        options kvm_intel emulate_invalid_guest_state=0
        options kvm ignore_msrs=1
      '';
    };
}
