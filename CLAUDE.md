# CLAUDE.md — dotfiles-Gentoo

Project memory for Claude Code, auto-loaded every session. The rules every dotgibson
repo shares (the system and its layers, `core/` being read-only, the `make` vocabulary,
no tooling attribution, commit conventions) are vendored from Core and pulled in here:

@core/CLAUDE.fleet.md

This file says only what is true of this repo. For the Core rules that are not fleet-wide
(the load order, the manifest contract) see dotfiles-core's
[`README.md`](https://github.com/dotgibson/dotfiles-core/blob/main/README.md) and
[`CONTRIBUTING.md`](https://github.com/dotgibson/dotfiles-core/blob/main/CONTRIBUTING.md).

## What this repo is

`dotfiles-Gentoo` is the **OS-native layer for Gentoo** in a **twelve-repo dotfiles system** built on a three-layer
model (Core → OS-native → Role). Stamped from the Fedora template (see `core/PORTING-MATRIX.md`). Source-based — `emerge` **compiles** packages, so expect real build time. **USE flags** gate features at compile time, and package names are full atoms (`category/name`).

## The rule that bites

`core/` is vendored Core and read-only here: fix it upstream (see the fleet rules above).

What belongs **here** is only the OS-native layer: the `emerge` package list (atoms), clipboard + paths, and the bootstrap.

## Where things are

- `os/gentoo.zsh` — clipboard + package-manager aliases for Gentoo
- `os/gentoo.capabilities`, `os/gentoo.systemd.capabilities` — the OpenRC and systemd
  declarations; `bootstrap.sh` links the one matching the running init, and
  `test/check-flavors.sh` holds them to one difference, the scheduler
- `os/gentoo.conf`, `os/gentoo.gitconfig` — tmux + git OS overlays
- `install/packages.txt` — Gentoo atoms
- `gentoo/` — Gentoo-specific extras (USE flags, etc.)
- `bootstrap.sh` — symlinks Core + OS files into place
- `core/` — vendored Core (read-only here; edit upstream in dotfiles-core)
