<!-- Back to top link -->
<a id="readme-top"></a>

<!-- Project Shields -->
<div align="center"><nobr>

[![dotgibson][dotgibson-shield]][dotgibson-url]<!--
-->[![CI][ci-shield]][ci-url]<!--
-->![Last Commit][lastcommit-shield]<!--
-->[![Contributors][contributors-shield]][contributors-url]<!--
-->[![Forks][forks-shield]][forks-url]<!--
-->[![Stargazers][stars-shield]][stars-url]<!--
-->[![Issues][issues-shield]][issues-url]<!--
-->[![MIT License][license-shield]][license-url]

</nobr></div>

> [!NOTE]
> **Community-maintained.** This repo still gets every Core release, and its CI still
> runs, but new tools and features land first on the three fully maintained OS repos:
> [dotfiles-MacBook](https://github.com/dotgibson/dotfiles-MacBook),
> [dotfiles-Windows](https://github.com/dotgibson/dotfiles-Windows) and
> [dotfiles-Debian](https://github.com/dotgibson/dotfiles-Debian). Issues and pull
> requests are welcome; fixes here are best-effort.

<!-- PROJECT LOGO -->
<br />
<div align="center">
  <a href="https://github.com/dotgibson/">
    <img src="https://raw.githubusercontent.com/dotgibson/.github/main/profile/logo.png" alt="Logo" width="80" height="80">
  </a>

  <h3 align="center">🐧 dotfiles-Gentoo</h3>

  <p align="center">
    The Gentoo OS-native layer — Portage, USE flags, source-based, over the shared Core.
    <br />
    <a href="https://dotgibson.g3rt.com/docs"><strong>Explore the docs »</strong></a>
    <br />
    <br />
    <a href="https://dotgibson.g3rt.com/playground/">View Demo</a>
    &middot;
    <a href="https://github.com/dotgibson/dotfiles-Gentoo/issues/new?labels=bug">Report Bug</a>
    &middot;
    <a href="https://github.com/dotgibson/dotfiles-Gentoo/issues/new?labels=enhancement">Request Feature</a>
  </p>
</div>

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#languages">Languages</a></li>
        <li><a href="#tools">Tools</a></li>
      </ul>
    </li>
    <li><a href="#getting-started">Getting Started</a></li>
    <li><a href="#whats-in-this-layer">What's In This Layer</a></li>
    <li><a href="#contributing">Contributing</a></li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->
## About The Project

[![dotfiles-Gentoo — terminal demo][product-screenshot]](https://dotgibson.g3rt.com)

**`dotfiles-Gentoo` is the OS-native layer for Gentoo** — the capstone of the
Linux set, and one node in a cross-platform dotfiles system. The shared **Core**
(zsh, tmux, Neovim, git, starship, mise) is authored once in
[`dotfiles-core`](https://github.com/dotgibson/dotfiles-core) and vendored under
`core/` via `git subtree`, so a clone is self-contained. This repo adds only what
is genuinely Gentoo: Portage/`emerge`, full `category/name` atoms, USE flags, and
the source-build mitigations.

Gentoo is stamped from the [`dotfiles-Fedora`](https://github.com/dotgibson/dotfiles-Fedora)
template per the [porting matrix][porting] — the most educational and most
time-expensive of the set, since `emerge` **compiles** packages. The full docs
live on the [documentation site][docs].

The system is three layers, each building on the one below:

| Layer         | Lives in                                                                                              | Owns                                                  |
| ------------- | ----------------------------------------------------------------------------------------------------- | ----------------------------------------------------- |
| **Core**      | [`dotfiles-core`](https://github.com/dotgibson/dotfiles-core) → vendored into every OS repo's `core/` | zsh, tmux, nvim, git, starship — identical everywhere |
| **OS-native** | `dotfiles-{MacBook,Windows,Fedora,Arch,Debian,openSUSE,Alpine,Gentoo}` (this repo among them)         | package manager, clipboard, paths                     |
| **Role**      | `dotfiles-Offense`, `dotfiles-Defense`                                                                | offensive / defensive tooling                         |

### Languages

No new languages — this layer is shell and package config over
[Core's language stack](https://github.com/dotgibson/dotfiles-core#languages).

### Tools

- [![Gentoo][gentoo-shield]][gentoo-url]
- [![Portage][portage-shield]][portage-url]
- [![eix][eix-shield]][eix-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- GETTING STARTED -->
## Getting Started

### Prerequisites

An existing Gentoo system and **Git**, run as root or with `sudo`/`doas`
configured. Because `emerge` compiles from source, expect real build time — the
hub write-up covers the two biggest time-savers (the binhost and `rust-bin`).

### Installation

```sh
git clone https://github.com/dotgibson/dotfiles-Gentoo ~/dotfiles-Gentoo
cd ~/dotfiles-Gentoo
./bootstrap.sh
exec zsh
```

`core/` is a vendored copy and is **already present** in a clone — there is no
submodule step. `bootstrap.sh` is idempotent: it emerges the package list
(skipping and reporting any keyword-masked atom) and symlinks Core + the Gentoo
layer into place. Anything best-effort that fails is collected and listed at the
end of the run rather than scrolling past mid-`emerge`.

| Flag                  | Effect                                                                                                                                      |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| `--dry-run`           | print the full plan — every package, symlink and rewrite — and change nothing                                                               |
| `--no-sync`           | skip the slow `emerge --sync` on re-runs                                                                                                    |
| `--links-only`        | re-link configs without touching Portage (needs no privileges)                                                                              |
| `--strict`            | exit non-zero if any best-effort step failed — see the note under the table                                                                 |
| `--no-portage-config` | leave `/etc/portage` alone (keyword/licence-masked atoms are then skipped)                                                                  |
| `--desktop`           | also emerge the i3 desktop, reached over RDP (xrdp is built from source)                                                                    |
| `--no-extras`         | skip the five opt-in tools — `ast-grep`, `jnv`, `watchexec` (cargo builds), `ouch` (`app-arch/ouch`, GURU) and `jj` (`dev-vcs/jj`, emerged) |
| `--user`              | install everything into `$HOME` — no `emerge`, no `/etc/portage`, no privileges                                                             |
| `--only zsh,nvim`     | wire ONLY these Core module groups                                                                                                          |
| `--skip tmux`         | wire everything EXCEPT these groups                                                                                                         |

**`--strict` is off by default, and that is a decision.** The run always ends with an
honest ledger of every best-effort step that did not complete; `--strict` turns that
ledger into a non-zero exit. It is deliberately *not* the default, and deliberately
not wired into the weekly unstubbed sweep, because the ledger mixes two unlike
things — a genuine provisioning gap (an atom that will never install here) and an
infrastructure blip (a rate-limited `mise.run`, a GURU sync hiccup, a failed `tpm`
clone). A gate that goes red for somebody else's outage is one everybody learns to
ignore.

What that left missing was any consumer of the ledger at all: the first sweep leg
ever to run to completion reported a box shipped without `shellcheck` and without
`ouch`, and went green. The answer is a far-side assertion rather than a stricter
exit — `make assert-provisioned` checks that every atom in `install/packages.txt`
actually put its binary on `PATH` (hard failure) and reports the best-effort tools
separately (warning). Use `--strict` when you want the run itself to carry the exit
code.

Module groups are `zsh nvim tmux git prompt tools`; they affect wiring only, never
package provisioning. Run `./bootstrap.sh --help` for the full usage. On a fresh
box, `--dry-run` first is cheap and tells you exactly what the run will do.

### No root on this box?

`emerge` needs privileges. If the account has none — no `sudo`, a locked-down
work machine, a shared host — `bootstrap.sh --user` installs the whole stack into
`$HOME` instead, and it is selected **automatically** in either of the two ways an
account can lack them:

- there is no `sudo`/`doas` **binary** at all, or
- the binary is there and this account cannot use it — `gerrrt is not in the
  sudoers file`, a mistyped password, or no TTY to prompt on.

The second is the common one, and it used to be a dead end: the escalator resolved
fine, then authentication failed and the run aborted with nothing installed.

Only one of those causes is irrecoverable — an account that is genuinely not in
sudoers, where no password would work. A mistyped password or a run with no
terminal to prompt on **is** fixable by re-running. Falling back suits all three:
the recoverable cases get a working `$HOME` install now and a system-wide one
whenever they re-run, rather than `exit 1` and nothing. The warning names all
three, so nobody goes hunting for a permissions problem they do not have.

```sh
./bootstrap.sh --user      # or just ./bootstrap.sh — it falls back on its own
```

What changes:

|                | privileged run               | `--user`                                                                                                              |
| -------------- | ---------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| tool stack     | `emerge` (39 atoms) + GURU   | mise prebuilt binaries (`gentoo/mise-tools.toml`)                                                                     |
| gaps           | cargo / `go install`         | same — `procs`, `git-absorb`, `sesh`                                                                                  |
| zsh            | `app-shells/zsh`             | built from source into `~/.local` (pinned + SHA-256 verified)                                                         |
| login shell    | `chsh`                       | a guarded `exec zsh -l` from `~/.bash_profile` — `chsh` cannot name a `$HOME` shell, since `/etc/shells` is root-only |
| `/etc/portage` | keywords + licence installed | untouched                                                                                                             |

It reaches the same place: **41/41 tools and all five integrations wired** in
`core doctor`, measured on a stable-profile Gentoo box with no `sudo` at all.

Two notes worth knowing. The tool manifest is installed to
`~/.config/mise/conf.d/`, not to `~/.config/mise/config.toml` — that file is Core's
seed adopted as a real, user-owned copy, so that `mise use -g` (mise's own documented
gesture) has somewhere safe to write; it was once a symlink into vendored `core/`, and
a global `mise use -g` then edited Core. Re-installing this repo's manifest into it
would clobber those pins, so the manifest lives in a `conf.d` file this repo owns
outright. And `--user` writes a `~/.zshenv` putting mise's shims
on `$PATH` before Core loads: without it Core's probes run before `mise activate`
and every `HAVE_*` stays unset, so `core doctor` reports ✓ for tools the shell is
not actually using ([dotfiles-core#425][c425]).

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- WHAT'S IN THIS LAYER -->
## What's In This Layer

Only what changes with the OS. The heavy lifting — the shell modules, editor, and
prompt — comes from vendored Core; this repo owns the Gentoo specifics:

- `bootstrap.sh` — `emerge` provision + Core/OS symlink wiring (idempotent)
- `install/packages.txt` — Portage atoms (modern CLI stack)
- `os/gentoo.zsh` — clipboard + package-manager aliases → `~/.config/zsh/80-os.zsh`
- `os/gentoo.capabilities` (OpenRC, cron) or `os/gentoo.systemd.capabilities` (systemd, user
  timer) — what Core needs to know about this box → `~/.config/zsh/os.capabilities`
- `gentoo/package.accept_keywords`, `gentoo/package.license` — **installed** to
  `/etc/portage/*/90-dotfiles-Gentoo` (skip with `--no-portage-config`). Without
  them a stable profile cannot install `zoxide`, `duf` or anything from GURU
- `gentoo/mise-tools.toml` — the `--user` tool manifest (mise, prebuilt binaries)
- `gentoo/package.use.desktop` — USE flags the desktop needs; `--desktop` installs it to
  `/etc/portage/package.use/90-dotfiles-Gentoo`
- `gentoo/package.use.example` — USE-flag overrides to review and copy by hand
  (USE is a per-machine choice; bootstrap sets only the desktop's, above)
- `core/` — vendored from `dotfiles-core` (read-only here; edit upstream)

The things that actually bite on Gentoo — cutting build time (binhost +
`rust-bin`), USE flags, keyword masking, full atoms, and living with Portage
(`@preserved-rebuild`, `dispatch-conf`, `gnews`) — are written up on the hub,
alongside the per-distro **[porting matrix][porting]**:

> **[→ dotfiles-Gentoo on the documentation hub][repo-docs]**

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTRIBUTING -->
## Contributing

This is an **OS-native layer**, so the contribution rule is a boundary rule:

1. **Never hand-edit `core/`.** It is a vendored copy of `dotfiles-core` and is
   overwritten on the next sync. Fix shared config **upstream** in
   `dotfiles-core`, run `make audit` there, then `make sync` fans it out here.
2. **Keep changes genuinely Gentoo.** If it would be identical on every distro,
   it belongs in Core; if it changes with the operator, it belongs in a role repo.
3. **Green the lint gate.** This repo's CI runs shellcheck + `bash -n` / `zsh -n`
   on the repo-owned shell (the vendored `core/` is excluded — it is gated
   upstream). Run it locally first — `make lint` mirrors that gate exactly.

Local checks, so a change is verified before it is pushed:

```sh
make lint               # shellcheck + bash -n + zsh -n (same files, same opts as CI)
make test               # the repo's own suite: the manifest rules that need no Portage tree
make check              # lint + a hermetic --links-only bootstrap into a throwaway HOME
make packages-check     # every atom exists and installs on a stable profile
make core-verify        # the vendored core/ is still the commit core.lock pins
make assert-provisioned # after a real run: every atom actually put its binary on PATH
make dry-run            # preview a full bootstrap, change nothing
make                    # the list
```

Those verb names are not local choices. Core declares one canonical `make` vocabulary
for every repo that vendors it — `help`, `lint`, `check`, `dry-run`, `packages-check`,
`core-verify`, `test` — so the verbs mean the same thing in all nine OS repos
([dotfiles-core#691][core691]). The pre-vocabulary spelling `make check-packages` still
works as an alias; the rule is that the canonical name exists, not that the old one dies.

`make test` runs `test/check-manifests.sh`, which asks only the manifest questions whose
answer needs no Portage tree, no ARCH and no network — atom shape, no atom asked for by
two lists at once, every `# bin:` and `# min:` contract actually parsing, every keyword
line going through `__ARCH__`. That sounds redundant next to `packages-check` and is not:
`packages-check` exits 0 without a tree, and the `packages` workflow that does have one is
path-filtered, so a PR touching only `bootstrap.sh`'s atom lists got no manifest signal at
all. It runs on every PR in seconds on a plain runner. It also runs `test/check-flavors.sh`:
the OpenRC and systemd declarations differ only in the scheduler, and `bootstrap.sh` links
the one that matches how the box booted.

`packages-check` and `assert-provisioned` ask the same question from opposite sides
of a bootstrap — *could this install?* against a Portage tree, and *did it?* against
`PATH`. Only the second can see a box that finished green while shipping without a
tool, which is exactly what happened.

`make packages-check` is the one worth knowing about: it reads real Portage trees
and fails if `install/packages.txt` names an atom that does not exist, or names one
with no stable keyword that `gentoo/package.accept_keywords` does not cover — the
two mistakes this repo has actually made, both previously caught only by hand and
written up as a comment warning the next person.

It also reads the three atom lists `bootstrap.sh` hard-codes and checks them the same
way — `guru_install` against the GURU overlay, the opt-in `extras_install` against
`::gentoo`, and the opt-in `guru_extras_install` against GURU — because a third
mistake got made in the one place the first two checks could not see:
`app-misc/gum` sat in that list for months with no
ebuild in either tree, failing every run, while the `accept_keywords` line we
shipped for it made the tally's "needs a keyword" advice look already taken. So the
gate now also rejects a keyword line whose atom exists in neither tree — the line
that unmasks nothing is what hid the phantom atom. Sync GURU (`eselect repository
enable guru && emaint sync -r guru`) or point `GURU_TREE` at a checkout; without one
those checks announce that they skipped rather than passing quietly.

### What gates `main`

`main` is protected by a repository ruleset. Direct pushes are closed; everything
lands through a PR, which must be up to date with `main` and green on:

| Check                                             | From                 | What it covers                                                           |
| ------------------------------------------------- | -------------------- | ------------------------------------------------------------------------ |
| `guard / integrity`                               | `core-integrity.yml` | the vendored `core/` tree still matches the Core commit `core.lock` pins |
| `lint / shell lint (shellcheck · shfmt · syntax)` | `lint.yml`           | shellcheck + `bash -n` + `zsh -n` over every repo-owned shell file       |
| `lint / actionlint (workflow self-check)`         | `lint.yml`           | the workflows themselves                                                 |
| `test / lint`, `test / links-only`                | `bootstrap.yml`      | `bootstrap.sh` wires a `gentoo/stage3` container end to end              |

`make lint` runs the same shell checks locally, with the same file selection and
options, so you can be green before you push.

**Upgrading an existing box:** `shellcheck` now comes from `dev-util/shellcheck-bin`
(upstream's static build, stable on amd64/arm64) rather than `dev-util/shellcheck`,
which is Haskell and cannot resolve on a stable profile — its blocker is
`>=dev-haskell/aeson-1.4.0`, one level down, so keywording `shellcheck` itself
unmasks nothing. The two atoms block each other, so if you previously unmasked the
GHC chain by hand, take the old one off before re-running:

```sh
emerge --unmerge dev-util/shellcheck
```

The bootstrap will not do that for you — removing a package you installed is not its
call — but its ledger now tells a blocker apart from a mask and names the unmerge.

**And check `/etc/portage/package.accept_keywords/` for `*.pre-dotfiles.*` files.**
Older versions of this bootstrap wrote their backups *into* that directory, and
Portage reads every file there — so each backup is still live config, and a keyword
line this repo has since deleted is still in effect on your box. New backups go to
`/var/lib/dotfiles-Gentoo/portage-backups/` instead, and the bootstrap warns when it
finds old ones, but it will not delete them: they may be your only copy of what was
in `/etc/portage` before this repo first ran. Review, then remove:

```sh
ls /etc/portage/package.accept_keywords/*.pre-dotfiles.*
```

One thing `check-packages` structurally **cannot** see: it asks, per atom, "does this
have a stable keyword, or a line in `gentoo/package.accept_keywords`?" — never
"does it *resolve*?". `dev-util/shellcheck` passed every check in it while being
flatly uninstallable, because its blocker was a masked *dependency*
(`>=dev-haskell/aeson-1.4.0`) one level down. Only Portage's resolver can answer
that, so the `packages` workflow now also runs `emerge -p` over the whole set in the
container, with the shipped keyword files rendered into `/etc/portage` first. That
step is advisory for one cycle and then becomes fatal.

Two gates are deliberately **not** required. `packages` (the atom validator)
fetches a whole Portage tree and has nothing to say about a PR that does not touch
the package set, so it stays paths-filtered and advisory — and a paths-filtered
check *cannot* be required, because a check that never runs stays pending and
blocks the PR forever. CodeQL is left advisory for the same reason: its triggering
is not ours to guarantee.

Merge commits are kept enabled on purpose. `git subtree pull` writes a merge into
each `sync/core-*` branch, and that merge is what later subtree pulls compute
against — squash-only or required-linear-history would flatten it and break Core
fan-out into this repo.

Bugs and ideas: open an
[issue](https://github.com/dotgibson/dotfiles-Gentoo/issues).

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- LICENSE -->
## License

Distributed under the MIT License. See [`LICENSE`](LICENSE) for more information.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTACT -->
## Contact

Garrett Allen - [@gerrrrt](https://x.com/gerrrrt) - [LinkedIn](https://linkedin.com/in/garrettallen2)

Project Link: [dotgibson](https://github.com/dotgibson/)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- Markdown Links & Images -->
[product-screenshot]: assets/demo.gif
[repo-docs]: https://dotgibson.g3rt.com/docs/repos/dotfiles-Gentoo
[porting]: https://dotgibson.g3rt.com/docs/reference/porting-matrix
[c425]: https://github.com/dotgibson/dotfiles-core/issues/425
[dotgibson-shield]: https://img.shields.io/github/v/release/dotgibson/dotfiles-core?style=plastic&label=dotgibson&labelColor=181717&logo=data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAIAAAD8GO2jAAAF1klEQVR4nLSWbUxT7RnHr9PT09MXSltaoC9QXkqR16Iwhb0Iw8VYYE7jPri5aBaZzpmFZbpolpn4QeMyM%2BM%2B7MVt0Q9LNJIlxCzqxGWS6aKAig51vBQKIi3QltpCS0%2Fbc879pD1N3%2Bnz4fG5Pl2977v%2F331d131f5%2BZrddWQZAgAgy9uCRlefICzT6GeIsP%2FXF15kahmu9JglGmLRQoRQdIQWgu77BuWGe%2Fo%2BOqym8odApaWomTT1%2Bl2HqirahaTuJ9kQMggkgYhDRGfRiQDZBi9fuf52%2BD7l1b3ZhRcmq%2FMnBHmibuO7fvWoTalVoDjQRwL8RGgEOtzB0MbtBDnkRjGR0AgTK%2BQfNukr1LKXlhXKZpJSxTKGoFSq9vf16tQ8%2FiEh094Vu0L449mLGMup20DRWuFYVCiFm%2BvU36nTbOlMB%2BnCDxIOBzhvv6nFpc3TS0dUKDRHzh1Jk9O8wlPYN326Oa%2FJobnN8shAOxqKjrdXa8WSnGKWPewR%2FuHLG5P8oKUFJHi%2FH19F6UKEQ%2BnbJap27%2B%2BtWR15VAHgLkV%2F%2F0xW6OuQCfNE4PgmyX6f0xZKYbJDuj43lmtoYqHU%2FaZdwNXr4eoUG51zqgw%2B%2FCtrbm0UCeRynBhqVj2YC4RNC%2FuqStbKkydAODzeO7%2B6QYTpnOIYgB729R729RY9DAGafb0wDOHLwAA5vKK1mJNFoCpsxeLLn%2Fy91uU359719%2FfVXL%2BSM35IzU9rcXciCcQujz0imOfbGhOB0jkGo2hFQBW7Quzr0Zzq6vyBT%2FuKY%2BHErfBmQWLK1Lhr6l1OkleCqC0poPb%2FuTwv3OrA8DPDhgkokgLmLX77o86kqcGJmaj5xjr1JWlAAr1Js75MDEGAAI%2B1mvWX%2F1JY29XmYDPS5ZoNsrM24si1xSh3%2FRbGBYlz%2F73g41ztqliqYv1onyVHgDocMjjXASAKycavlqnZBHa2ajcasjv%2B8MbAPhRV9nI5MezB41crIPPHWOW9Gtl9XhDDCMCokIqSwGQ4shvyucFhEQCnqlSdm9k%2BdKt6XM%2FqO7aof7t8YbIIW5SHdpVIhUTAOAP0L8bmM3MHgJwByidQCgnhSmAqOEYnQ8AgRBr%2FuUzKsgggIs3pyVCfkeTCgAmFtaNOgm39C%2F3511r2W8JYvIAJbIaAwQ3vKAEoVgRaTQIBYKxqxgMs6euvdUXiQDgeHd5rV7K1fb2kC2rOgaYghQBMJ5grI3HUGuuhQiNIOWq8sy%2FLTgCKplgT0ZtCyprWw7%2FvKCyNr6yQqYg8cim59a9KQDnwv84R1%2F99UwAzsMya4vxeOYLN7YePGG%2BcAPjxXS%2BoavknFfOlRTAh8nHKNqLa1v2ZwK6dxQZtHk5ahu3%2FcYmLsoh%2B%2FsUgN%2BztDQzEvkYFBurGnan%2FS1%2B1P98L1FbxLIPzh193X%2FtwbmjiGUBYHd5nVFRCABPlxdtfh%2B3LHGKxof%2Bqo90C6yj58yi9Tm1kWjr94ZXsGhTuDuynAx2z0245yY4X06Kf9HWFd0N%2BuPbsUR64%2B3a57Erig2qIoOIlJSUNE69GWTZRFufXvRNL%2Fo2ywyJE1fMP6xWqHBEP5yfvP7%2FbAAAsFufG01mkVCqkGvLyrbNTD2mw9kfDckmE0oudx9rUZfhiF5Zd%2F%2F00QDF0NkBTJhanB3e0riHJIRKhXarqWfdu%2Bx0WnOot1ftuNR90lhQzEO0L7B2YvCm3b%2BWNI%2ByffSLq757%2BPcquYaIvBtgdcXycuzO9MzTFdccd9IwDNMVlDaXbzPXtxsVhQRDEQzl8i6d%2Buf12Y%2BONDVMo6vOfHWJxHLz3l811u8WAEZABCNAAHSI8n8k2HABKRJjLJ8JECxFMAE%2BHXhiGb7yn35vcCNDKVsEcSuv%2BEpn%2B7Etla0CwAQIOBLBhrkt85kAnwm8mX95e%2FTOa9vUZiIxQI43r0Kura9uN5SYNMoyuVDGZ2nK73C65iy28Rezo44152bSKYAvz3ifVA1lDn0WAAD%2F%2F%2FWvXexgMwqgAAAAAElFTkSuQmCC
[dotgibson-url]: https://github.com/dotgibson/dotfiles-core/releases/latest
[ci-shield]: https://img.shields.io/github/check-runs/dotgibson/dotfiles-Gentoo/main?style=plastic&logo=githubactions&logoColor=white&label=CI
[ci-url]: https://github.com/dotgibson/dotfiles-Gentoo/actions/workflows/lint.yml
[lastcommit-shield]: https://img.shields.io/github/last-commit/dotgibson/dotfiles-Gentoo?branch=main&style=plastic&logo=git&logoColor=white
[contributors-shield]: https://img.shields.io/github/contributors/dotgibson/dotfiles-Gentoo.svg?style=plastic&logo=github
[contributors-url]: https://github.com/dotgibson/dotfiles-Gentoo/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/dotgibson/dotfiles-Gentoo.svg?style=plastic&logo=github
[forks-url]: https://github.com/dotgibson/dotfiles-Gentoo/network/members
[stars-shield]: https://img.shields.io/github/stars/dotgibson/dotfiles-Gentoo.svg?style=plastic&logo=github
[stars-url]: https://github.com/dotgibson/dotfiles-Gentoo/stargazers
[issues-shield]: https://img.shields.io/github/issues/dotgibson/dotfiles-Gentoo?style=plastic&logo=github
[issues-url]: https://github.com/dotgibson/dotfiles-Gentoo/issues
[license-shield]: https://img.shields.io/github/license/dotgibson/dotfiles-Gentoo.svg?style=plastic
[license-url]: https://github.com/dotgibson/dotfiles-Gentoo/blob/main/LICENSE
[docs]: https://dotgibson.g3rt.com/docs
[gentoo-shield]: https://img.shields.io/badge/Gentoo-54487A?style=plastic&logo=gentoo&logoColor=white
[gentoo-url]: https://www.gentoo.org
[portage-shield]: https://img.shields.io/badge/Portage_·_emerge-54487A?style=plastic
[portage-url]: https://wiki.gentoo.org/wiki/Portage
[eix-shield]: https://img.shields.io/github/v/release/vaeth/eix?style=plastic&logo=gnometerminal&logoColor=24283B&label=eix&labelColor=BB9AF7&color=3D59A1
[eix-url]: https://github.com/vaeth/eix
[core691]: https://github.com/dotgibson/dotfiles-core/issues/691
