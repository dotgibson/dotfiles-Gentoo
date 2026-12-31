#!/usr/bin/env bash
# dotfiles-Gentoo/test/check-flavors.sh
# ──────────────────────────────────────────────────────────────────────────────
# Gentoo boots with OpenRC or systemd, and the daily job is scheduled differently on each:
# cron, or a systemd user timer. So there are two capability declarations, kept in step BY
# HAND, and bootstrap.sh links the one that matches. This holds both halves:
#   1. the two files differ in the scheduler keys and in nothing else;
#   2. bootstrap.sh's own hook, run for real into a throwaway HOME, links each one. Only the
#      hook: the whole script refuses to run off Gentoo, and this suite runs on any host.
# Exit codes: 0 pass · 1 a file is missing · 2 a finding
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

OPENRC=os/gentoo.capabilities
SYSTEMD=os/gentoo.systemd.capabilities
fails=0
bad() {
  printf '  ✗ %s\n' "$*" >&2
  fails=$((fails + 1))
}
ok() { printf '  ✓ %s\n' "$*"; }

for f in "$OPENRC" "$SYSTEMD"; do
  [[ -r "$f" ]] || {
    bad "not readable: $f"
    exit 1
  }
done

# The assignments of a declaration, minus the scheduler keys, sorted.
shared_keys() { grep -vE '^[[:space:]]*(#|$)' "$1" | grep -vE '^SCHEDULER(_UNIT_DIR)?=' | LC_ALL=C sort; }

echo ":: the two declarations"
if d="$(diff <(shared_keys "$OPENRC") <(shared_keys "$SYSTEMD"))"; then
  ok "identical apart from the scheduler"
else
  bad "$OPENRC and $SYSTEMD differ in more than the scheduler (edit both):"
  printf '%s\n' "$d" >&2
fi
if grep -qx 'SCHEDULER=cron' "$OPENRC"; then ok "OpenRC: cron"; else bad "$OPENRC must declare SCHEDULER=cron"; fi
if grep -qx 'SCHEDULER=systemd' "$SYSTEMD" && grep -q '^SCHEDULER_UNIT_DIR=.' "$SYSTEMD"; then
  ok "systemd: a user timer"
else
  bad "$SYSTEMD must declare SCHEDULER=systemd and a SCHEDULER_UNIT_DIR"
fi

echo ":: bootstrap.sh links the one that matches the running init"
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT
mkdir "$tmp/marker"
# The init probe and the hook, lifted out of bootstrap.sh so the shipped lines are what runs.
sed -n '/^IS_SYSTEMD=0$/,/^if .*BOOTSTRAP_SYSTEMD_MARKER/p; /^bootstrap_wire_pre_loader() {$/,/^}$/p' \
  bootstrap.sh >"$tmp/hook.sh"
# links_for <name> <marker> <expected file>
links_for() {
  local home="$tmp/$1" got
  mkdir -p "$home"
  # shellcheck disable=SC2016  # expanded by the child shell
  if ! env HOME="$home" DOTFILES="$PWD" CONFIG="$home/.config" USER_MODE=0 \
    BOOTSTRAP_SYSTEMD_MARKER="$2" HOOK="$tmp/hook.sh" bash -c '
      set -euo pipefail
      . core/lib/bootstrap-lib.sh
      . "$HOOK"
      blib_link_os_layer "$DOTFILES" "$CONFIG" gentoo
      bootstrap_wire_pre_loader' >"$tmp/$1.log" 2>&1; then
    bad "$1: the bootstrap hook failed:"
    tail -20 "$tmp/$1.log" >&2
    return 0
  fi
  got="$(readlink "$home/.config/zsh/os.capabilities" || true)"
  if [[ "$got" == */"$3" ]]; then ok "$1 -> $3"; else bad "$1: linked '${got:-nothing}', expected $3"; fi
}
links_for openrc "$tmp/no-such-marker" "$OPENRC"
links_for systemd "$tmp/marker" "$SYSTEMD"

((fails == 0)) || exit 2
