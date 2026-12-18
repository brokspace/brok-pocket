#!/usr/bin/env bash
# Use a Pocket Context with today's brok (no context shard support yet): copy its items into the
# workspace's shared memories, where brok reads them with standing `repository` and puts them in
# Context Packs. Tagged `pocket-<name>` so `remove` can take them out again.
#
#   scripts/use-today.sh add <pocket> <workspace>
#   scripts/use-today.sh remove <pocket> <workspace>
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
[ $# -eq 3 ] || { sed -n '6,7p' "$0" | sed 's/^# *//'; exit 2; }
action="$1"; pocket="$2"; dest="$3/.brokspace-memory"
src="$root/contexts/$pocket/items"
[ -d "$src" ] || { echo "error: no pocket $pocket in $root/contexts" >&2; exit 1; }
[ -d "$3/.brokspace" ] || { echo "error: $3 is not a brok workspace (run brok init there)" >&2; exit 1; }

case "$action" in
  add)
    mkdir -p "$dest"
    for item in "$src"/*.md; do
      out="$dest/pocket-$pocket-$(basename "$item")"
      sed -E "s/^tags: \[(.*)\]$/tags: [\1, pocket-$pocket]/" "$item" >"$out"
      echo "added ${out#"$3"/}"
    done
    echo "These files are under the project: commit them to share, or add .brokspace-memory/pocket-* to .gitignore."
    ;;
  remove)
    rm -f "$dest/pocket-$pocket-"*.md
    echo "removed pocket-$pocket-* from ${dest#"$3"/}"
    ;;
  *) echo "error: unknown action $action (add or remove)" >&2; exit 2 ;;
esac
