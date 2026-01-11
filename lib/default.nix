{
  inputs,
  outputs,
  stateVersion,
  mkLatestOverlay,
  ...
}:
let
  helpers = import ./helpers.nix { inherit inputs outputs stateVersion mkLatestOverlay; };
in
{
  inherit (helpers)
    mkDarwin
    mkHome
		mkNixOS
    forAllSystems
    ;
}
