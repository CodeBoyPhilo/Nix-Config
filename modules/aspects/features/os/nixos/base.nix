{ ... }:
{
  den.aspects.nixos-base.nixos =
    {
      hostname,
      lib,
      pkgs,
      platform,
      ...
    }:
    {
      system.stateVersion = "25.05";

      nix = {
        settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          trusted-users = [
            "root"
            "phil_oh"
          ];
        };
      };

      nixpkgs = {
        config.allowUnfree = true;
        hostPlatform = lib.mkDefault "${platform}";
      };

      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };

      environment.systemPackages = with pkgs; [
        vim
        wget
        curl
        blueman
        cachix
        wl-clipboard
        playerctl
        gparted
        polkit_gnome
        nh
        nix-output-monitor
        nvd
      ]
      ++ lib.optionals (hostname == "lanix") [
        cudaPackages.cudatoolkit
        nvtopPackages.nvidia
        libnotify
        unicode-character-database
        localsend
        bun
        chromium
      ]
      ++ lib.optionals (hostname == "lenix") [
        brightnessctl
        openjdk11-bootstrap
      ];

      services.printing.enable = lib.mkIf (hostname == "lanix") true;

      programs.zsh.enable = true;
      programs.fish.enable = true;
      programs.nix-ld.enable = true;
      programs.appimage = {
        enable = true;
        binfmt = true;
      };

      specialisation = lib.mkIf (hostname == "lanix") {
        "deep-learning".configuration = {
        systemd.defaultUnit = lib.mkForce "multi-user.target";
        boot.kernelParams = lib.mkAfter [
          "video=HDMI-A-4:d"
          "video=HDMI-A-3:e"
        ];

        fonts.packages = [
          pkgs.maple-mono.NF-CN
          pkgs.noto-fonts-color-emoji
        ];

        services.kmscon = {
          enable = lib.mkForce true;
          useXkbConfig = lib.mkForce true;
          extraOptions = lib.mkForce "--term xterm-256color";
          config = {
            hwaccel = lib.mkForce false;
            use-original-mode = false;
            mode = "2560x1600";
            font-engine = "pango";
            font-name = "Maple Mono NF CN";
            font-size = 20;
            font-dpi = 96;
            palette = "custom";
            palette-black = "51, 51, 51";
            palette-red = "237, 171, 171";
            palette-green = "164, 223, 174";
            palette-yellow = "238, 207, 160";
            palette-blue = "143, 199, 255";
            palette-magenta = "210, 204, 255";
            palette-cyan = "161, 232, 229";
            palette-light-grey = "243, 242, 242";
            palette-dark-grey = "102, 102, 102";
            palette-light-red = "255, 196, 196";
            palette-light-green = "189, 248, 199";
            palette-light-yellow = "255, 232, 185";
            palette-light-blue = "168, 224, 255";
            palette-light-magenta = "235, 229, 255";
            palette-light-cyan = "186, 255, 254";
            palette-white = "255, 255, 255";
            palette-foreground = "203, 213, 225";
            palette-background = "30, 30, 31";
          };
        };

        services.xserver.enable = lib.mkForce false;

        services.displayManager.sddm.enable = lib.mkForce false;
        services.displayManager.sddm.wayland.enable = lib.mkForce false;
        services.desktopManager.plasma6.enable = lib.mkForce false;
        programs.hyprland.enable = lib.mkForce false;
        programs.mango.enable = lib.mkForce false;
        programs.niri.enable = lib.mkForce false;
        };
      };
    };
}
