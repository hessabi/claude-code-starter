#!/bin/bash
# Installs the starter kit into ~/.claude. macOS only, no downloads, no sudo.
#   bash install.sh --dry-run            show what would change
#   bash install.sh --rules FILE         install, using FILE as your house rules
#   bash install.sh --check              confirm it is installed and the guard works
#   bash install.sh --uninstall          remove the kit, keep your house rules
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
target=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
kit_home="$target/starter-kit"
settings="$target/settings.json"
state="$kit_home/state.json"
guard="$kit_home/guard.sh"
hook_command="/bin/bash \"$guard\""
skills="new-project plan-first vet-code wrap-up"
mode=install
rules=""

fail() { echo "Stopped: $1" >&2; exit 1; }

while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) mode=dry-run ;;
    --check) mode=check ;;
    --uninstall) mode=uninstall ;;
    --rules) [ $# -ge 2 ] || fail "--rules needs a file"; rules=$2; shift ;;
    -h|--help) sed -n '2,6p' "$0"; exit 0 ;;
    *) fail "unknown option $1" ;;
  esac
  shift
done

[ "$(uname)" = Darwin ] || fail "this installer is for Mac only"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

merge() { # $1 = add or remove; writes results to $work, prints the list of changes
  osascript -l JavaScript "$here/kit/merge-settings.js" "$1" "$settings" "$here/kit/settings.json" \
    "$state" "$hook_command" "$work/settings.json" "$work/state.json" 2>&1 ||
    fail "could not read $settings. It may contain a typo. Nothing was changed."
}

backup() {
  [ -f "$settings" ] || return 0
  mkdir -p "$kit_home/backups"
  local copy
  copy="$kit_home/backups/settings-$(date +%Y%m%d-%H%M%S)-$$.json"
  cp "$settings" "$copy"
  echo "- backed up settings.json to $copy"
}

ours() { [ -f "$target/skills/$1/.starter-kit" ]; }

if [ "$mode" = check ]; then
  bad=0
  report() { if [ "$2" = 0 ]; then echo "OK       $1"; else echo "MISSING  $1"; bad=1; fi; }
  for s in $skills; do [ -f "$target/skills/$s/SKILL.md" ] && r=0 || r=1; report "skill /$s" $r; done
  [ -f "$target/CLAUDE.md" ] && r=0 || r=1; report "house rules" $r
  [ -f "$settings" ] && [ -z "$(merge add)" ] && r=0 || r=1; report "safety rules" $r
  verdict=$(echo '{"tool_input":{"command":"rm -rf ~/Documents"}}' | /bin/bash "$guard" 2>/dev/null || true)
  case "$verdict" in *'"deny"'*) r=0 ;; *) r=1 ;; esac
  report "guard blocks a dangerous command (test only, nothing deleted)" $r
  exit $bad
fi

if [ "$mode" = uninstall ]; then
  [ -f "$guard" ] || fail "the kit is not installed in $target"
  merge remove > "$work/log"
  backup
  [ ! -f "$settings" ] || cat "$work/settings.json" > "$settings"
  sed 's/^/- /' "$work/log"
  for s in $skills; do
    if ours "$s"; then rm -rf "${target:?}/skills/$s"; echo "- removed skill /$s"; fi
  done
  rm -f "$guard" "$state"
  echo "Done. Your house rules and backups are still in $target."
  exit 0
fi

[ -z "$rules" ] || [ -s "$rules" ] || fail "house rules file not found or empty: $rules"
if [ -n "$rules" ] && grep -q '{{' "$rules"; then fail "$rules still has unfilled {{blanks}}"; fi

merge add > "$work/log"
if [ "$mode" = dry-run ]; then
  echo "Preview only. This would change $target:"
else
  echo "Installing into $target:"
  mkdir -p "$target/skills" "$kit_home"
fi

for s in $skills; do
  if [ -e "$target/skills/$s" ] && ! ours "$s"; then
    echo "- SKIP skill /$s: you already have one with that name"
  else
    echo "- add skill /$s"
    [ "$mode" = dry-run ] && continue
    mkdir -p "$target/skills/$s"
    cp "$here/kit/skills/$s/SKILL.md" "$target/skills/$s/SKILL.md"
    touch "$target/skills/$s/.starter-kit"
  fi
done

if [ -s "$work/log" ]; then sed 's/^/- /' "$work/log"; else echo "- safety settings already in place"; fi
if [ -e "$target/CLAUDE.md" ]; then
  echo "- KEEP your existing house rules (CLAUDE.md), unchanged"
elif [ -n "$rules" ]; then
  echo "- add your house rules (CLAUDE.md)"
else
  echo "- house rules (CLAUDE.md) are added when you pass --rules FILE"
fi

[ "$mode" = dry-run ] && exit 0

cp "$here/kit/hooks/guard.sh" "$guard"
cp "$work/state.json" "$state"
if [ -s "$work/log" ]; then
  backup
  cat "$work/settings.json" > "$settings"
fi
if [ -n "$rules" ] && [ ! -e "$target/CLAUDE.md" ]; then cp "$rules" "$target/CLAUDE.md"; fi
echo "Done. Start a new Claude Code session to use it."
