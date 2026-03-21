{ ... }:
{
  programs.bat = {
    enable = true;
    config = {
      theme = "Maple";
    };
    themes = {
      Maple = {
        src = ./maple.tmTheme;
      };
    };
  };
}
