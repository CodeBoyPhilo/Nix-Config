{ ... }:
{
  den.aspects.atuin.homeManager = { ... }: {
    programs.atuin = {
      enable = true;

      enableBashIntegration = true;
      enableFishIntegration = true;
      enableZshIntegration = true;

      daemon = {
        enable = true;
        logLevel = "warn";
      };

      settings = {
        ai.enabled = true;
        update_check = false;

        auto_sync = true;
        sync_frequency = "5m";

        search_mode = "fuzzy";
        filter_mode = "directory";

        style = "compact";
        inline_height = 40;
        show_preview = true;
        enter_accept = false;

        secrets_filter = true;
      };
    };
  };
}
