{ ... }:
{
  den.aspects.julia.homeManager =
    { hostname, pkgs, ... }:
    if hostname == "lanix" then
    let
      runicWrapper = pkgs.writeShellScriptBin "runic" ''
        # Ensure Runic is installed in the @runic project
        if ! ${pkgs.julia}/bin/julia --project=@runic -e 'using Runic' 2>/dev/null; then
          echo "Installing Runic.jl..." >&2
          ${pkgs.julia}/bin/julia --project=@runic --startup-file=no -e 'using Pkg; Pkg.add("Runic")'
        fi

        # Run Runic with passed arguments
        exec ${pkgs.julia}/bin/julia --project=@runic --startup-file=no -e 'using Runic; exit(Runic.main(ARGS))' -- "$@"
      '';
    in
    {
      home.packages = with pkgs; [
        (julia.withPackages [
          "LanguageServer"
          "SymbolServer"
          "StaticLint"
        ])
        runicWrapper
      ];
    }
    else
      { };
}
