{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    (python312.withPackages (
      ps: with ps; [
        pip
        virtualenv
        numpy
        pandas
        click
				huggingface-hub
				torch
				scikit-learn
				seaborn
				matplotlib
      ]
    ))
  ];
}
