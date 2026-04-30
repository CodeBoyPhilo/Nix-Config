{ ... }:
{
  den.aspects.python.homeManager =
    { config, pkgs, ... }:
    {
      home.packages = with pkgs; [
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
            reportlab
            pdfplumber
            pypdf
            pyvista
            mkdocs
          ]
        ))
      ];
    };
}
