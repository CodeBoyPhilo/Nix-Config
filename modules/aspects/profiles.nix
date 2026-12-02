{ den, ... }:
{
  den.aspects = {
    codexbar.homeManager =
      {
        inputs,
        hostname,
        pkgs,
        ...
      }:
      if hostname == "lanix" then
        {
          home.packages = [
            inputs.codexbar.packages.${pkgs.stdenv.hostPlatform.system}.default
          ];
        }
      else
        { };

    # Standalone Home Manager features shared by Linux and Darwin homes.
    hm-common.includes = [
      den.aspects.home-base
      den.aspects.nixvim
      den.aspects.stylix
      den.aspects.bash
      den.aspects.fish
      den.aspects.starship
      den.aspects.zsh
      den.aspects.fonts
      den.aspects.wallpapers
      den.aspects.atuin
      den.aspects.btop
      den.aspects.direnv
      den.aspects.fd
      den.aspects.git
      den.aspects.github
      den.aspects.jj
      den.aspects.lazygit
      den.aspects.lsd
      den.aspects.uv
      den.aspects.gemini-cli
      den.aspects.texlive
      den.aspects.typst
      den.aspects.bat
      den.aspects.clock-rs
      den.aspects.dua
      den.aspects.duf
      den.aspects.fastfetch
      den.aspects.gittype
      den.aspects.witr
      den.aspects.glow
      den.aspects.gping
      den.aspects.llama-cpp
      den.aspects.minimap
      den.aspects.node-js
      den.aspects.popper
      den.aspects.procs
      den.aspects.silicon
      den.aspects.sops
      den.aspects.zellij
      den.aspects.tmux
      den.aspects.yazi
      den.aspects.tv
      den.aspects.kitty
      den.aspects.neovide
      den.aspects.ghostty
      den.aspects.hunk
    ];

    # Linux-only Home Manager desktop/dev layer.
    hm-linux.includes = [
      den.aspects.input-method
      den.aspects.opencode
      den.aspects.codex
      den.aspects.codexbar
      den.aspects.claude-code
      den.aspects.herdr
      den.aspects.tuxedo
      den.aspects.python
      den.aspects.julia
      den.aspects.zathura
      den.aspects.mpd
      den.aspects.folia-spotify
      den.aspects.pi-coding-agent
      den.aspects.lock
      den.aspects.caelestia-shell
      den.aspects.dms
      den.aspects.vicinae
      den.aspects.chatgpt
      den.aspects.claude-desktop
      den.aspects.hyprland
      den.aspects.handy
      den.aspects.mangowm
      den.aspects.niri
    ];

    # Darwin-only Home Manager desktop layer.
    hm-darwin.includes = [
      den.aspects.aerospace
      den.aspects.wezterm
      den.aspects.skim
    ];

    # NixOS OS-level modules from features/os/nixos.
    nixos-system.includes = [
      den.aspects.nixos-hardware
      den.aspects.codex-micro-access
      den.aspects.nixos-base
      den.aspects.bluetooth
      den.aspects.bootloader
      den.aspects.input-method
      den.aspects.networking
      den.aspects.sound-audio
      den.aspects.time-region
      den.aspects.nixos-users
      den.aspects.nixos-graphics
      den.aspects.desktop-environment
      den.aspects.virtualisation
      den.aspects.nixos-security
      den.aspects.nixos-services
    ];

    nixos-desktop = { };

    # NixOS app modules from features/apps/{common,nixos}.
    nixos-apps.includes = [
      den.aspects."1password"
      den.aspects.thunderbird
      den.aspects.obs
      den.aspects.db
      den.aspects.firefox
      den.aspects.zen-browser
      den.aspects.libreoffice
      den.aspects.obsidian
      den.aspects.gadgets
      den.aspects.handy
      den.aspects.work-louder-input
      den.aspects.steam
      den.aspects.spotify
      den.aspects.tidal
      den.aspects.vlc
      den.aspects.zotero
      den.aspects.wechat
      den.aspects.proton-mail
      den.aspects.zoom
    ];

    # nix-darwin OS-level modules from features/os/darwin.
    darwin-system.includes = [
      den.aspects.darwin-base
      den.aspects.darwin-user
    ];

    # Darwin app/modules from features/apps/{common,darwin} plus Darwin classes on shared aspects.
    darwin-apps.includes = [
      den.aspects.chatgpt
      den.aspects.wallpapers
      den.aspects."1password"
      den.aspects.betterdisplay
      den.aspects.firefox
      den.aspects.clash-verge
      den.aspects.displaylink
      den.aspects.ghostty
      den.aspects.outlook
      den.aspects.orbstack
      den.aspects.raycast
      den.aspects.onedrive
      den.aspects.zoom
      den.aspects.office
      den.aspects.obsidian
      den.aspects.discord
      den.aspects.wechat
      den.aspects.neteasemusic
      den.aspects.adobe-acrobat
      den.aspects.skim
      den.aspects.zotero
      den.aspects.opencode
    ];
  };
}
