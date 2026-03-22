{ pkgs, ... }:
{
  channels = import ./channels.nix { inherit pkgs; };
  downloads = import ./downloads.nix { inherit pkgs; };
  env = import ./env.nix { inherit pkgs; };
  fish-history = import ./fish-history.nix { inherit pkgs; };
  git-repos = import ./git-repos.nix { inherit pkgs; };
  path = import ./path.nix { inherit pkgs; };
  ssh-hosts = import ./ssh-hosts.nix { inherit pkgs; };
  systemd-units = import ./systemd-units.nix { inherit pkgs; };
  tmux-sessions = import ./tmux-sessions.nix { inherit pkgs; };
  unicode = import ./unicode.nix { inherit pkgs; };
  nix-search-tv = import ./nix-search-tv.nix { inherit pkgs; };
}
