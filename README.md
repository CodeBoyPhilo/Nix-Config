# Philo's Nix-Config

<p align="center">
  <img src="assets/my-rice.png" width="800" height="auto">
</p>

Personal Nix config for NixOS, nix-darwin, and Home Manager.

## Architecture

Repo uses `flake-parts` + `import-tree` + Den:

```text
flake.nix
modules/
  core/                 # flake-parts core, metadata, paths, checks
  den.nix               # Den flake module import
  hosts.nix             # active Den hosts and standalone homes
  builders.nix          # local constructors, overlays, special args
  systems.nix
  aspects/
    profiles.nix
    hosts/              # host aspects
    users/              # user/home aspects
    features/           # Den-native feature aspects
resources/              # static feature payloads
assets/                 # README/media assets
```

## Active hosts

- `m1-mbp`: Darwin + Home Manager
- `a18p-mbn`: Darwin + Home Manager
- `lanix`: NixOS + Home Manager
- `lenix`: NixOS + Home Manager

## Example usage

Apply Home Manager config:

```bash
home-manager switch --flake .#phil_oh@hostname
```

Apply nix-darwin config:

```bash
darwin-rebuild switch --flake .#hostname
```

First Darwin bootstrap, if needed:

```bash
nix build .#darwinConfigurations.hostname.system
./result/sw/bin/darwin-rebuild switch --flake .#hostname
```

Apply NixOS config:

```bash
sudo nixos-rebuild switch --flake .#hostname
```

On NixOS, `nh` can replace direct `home-manager switch` and `nixos-rebuild switch`.

## Hyprland on lanix

Home Manager generates Lua from declarative Nix settings, rules, startup commands,
and bindings in `modules/aspects/features/de/hyprland.nix`. Only window-first
navigation logic lives in `resources/hyprland/navigation.lua`; workspace order is
passed from Nix. Lenix still uses Hyprlang.

When migrating an existing Hyprlang session, select Lua backend after switching:

```bash
home-manager switch --flake '.#phil_oh@lanix'
hyprctl reload full-reset
```

Ordinary reload does not change configuration backends. Logging out and back in
also selects Lua; subsequent Lua edits use normal Home Manager reloads.

Run navigation checks without touching live session:

```bash
Hyprland --verify-config -c resources/hyprland/test_navigation.lua
```
