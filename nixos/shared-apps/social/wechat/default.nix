{ config, pkgs-latest, ... }:
{
  environment.systemPackages = with pkgs-latest; [
    wechat
  ];
}
