{ ... }:
{
  den.aspects.office.darwin = { lib, ... }: {
    homebrew.casks = lib.mkBefore [
      "microsoft-word"
      "microsoft-powerpoint"
      "microsoft-excel"
      "microsoft-onenote"
    ];
  };
}
