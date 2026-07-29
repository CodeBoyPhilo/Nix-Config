{ ... }:
{
  den.aspects.work-louder-input.nixos =
    {
      hostname,
      inputs,
      ...
    }:
    if hostname == "lanix" then
      {
        imports = [ inputs.work-louder-input.nixosModules.default ];

        programs.work-louder-input.enable = true;
      }
    else
      { };
}
