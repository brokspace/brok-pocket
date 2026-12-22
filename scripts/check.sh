#!/usr/bin/env bash
# Static checks for a context shard: the limits brok (`brok pocket check`) and brok-shard-check enforce, plus
# this repository's own rules (no em-dashes, skill layout). No brok needed.
set -euo pipefail
root="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
errors=0
fail() { echo "error: $*" >&2; errors=$((errors + 1)); }
front() { awk 'NR==1 && $0!="---"{exit} NR>1 && $0=="---"{exit} NR>1{print}' "$1"; }
bytes() { wc -c <"$1" | tr -d ' '; }
tokens() { LC_ALL=C awk '{n+=length($0)+1} END{printf "%d", (n+2)/3}' "$@"; }
secret='(AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY|gh[pousr]_[A-Za-z0-9]{30,}|xox[abpr]-[A-Za-z0-9-]{10,}|(password|passwd|secret|api[_-]?key)[[:space:]]*[:=][[:space:]]*[^[:space:]<{$]{6,})'

[ -f "$root/shard.json" ] || { echo "error: no shard.json in $root" >&2; exit 1; }
grep -q '"contexts"' "$root/shard.json" || fail "shard.json: no \"contexts\" field"

for pocket in "$root"/contexts/*/; do
  name="$(basename "$pocket")"; meta="$pocket/POCKET.md"; before=$errors
  [ -f "$meta" ] || { fail "$name: no POCKET.md"; continue; }
  head="$(front "$meta")"
  [[ "$name" =~ ^[a-z][a-z0-9-]{1,63}$ ]] || fail "$name: folder name must be lowercase kebab-case"
  grep -qx "name: $name" <<<"$head" || fail "$name: front matter name must match the folder"
  grep -q '^description: .' <<<"$head" || fail "$name: no description"
  grep -q '^topics: \[.\+\]' <<<"$head" || fail "$name: no topics"
  [ "$(bytes "$meta")" -le 4096 ] || fail "$name: POCKET.md over 4 KiB"
  budget="$(sed -n 's/^budget_tokens: \([0-9]*\)$/\1/p' <<<"$head")"; budget="${budget:-1200}"

  items=("$pocket"items/*.md)
  [ -e "${items[0]}" ] || { fail "$name: no items/*.md"; continue; }
  [ "${#items[@]}" -le 50 ] || fail "$name: more than 50 items"
  for item in "${items[@]}"; do
    rel="${item#"$root"/}"; ihead="$(front "$item")"
    grep -q '^title: .' <<<"$ihead" || fail "$rel: no title"
    grep -qE '^kind: (note|decision|fact)$' <<<"$ihead" || fail "$rel: kind must be note, decision or fact (constraint and convention are tags)"
    grep -q '^brok_' <<<"$ihead" && fail "$rel: brok_ keys are worked out by brok, do not set them"
    [ "$(bytes "$item")" -le 8192 ] || fail "$rel: over 8 KiB"
  done
  total=0; for f in "$meta" "${items[@]}"; do total=$((total + $(bytes "$f"))); done
  [ "$total" -le 65536 ] || fail "$name: pocket over 64 KiB"
  used="$(tokens "${items[@]}")"
  [ "$used" -le "$budget" ] || fail "$name: items are about $used tokens, over budget_tokens $budget"
  [ "$errors" -eq "$before" ] && echo "ok $name: ${#items[@]} items, ~$used/$budget tokens"
done

LC_ALL=C grep -rEIn "$secret" "$root/contexts" && fail "something that looks like a secret (lines above)"
grep -rEn '\]\((\.\./|/)' "$root/contexts" && fail "links that leave the pocket (lines above)"
grep -rsn "$(printf '\342\200\224')" "$root/contexts" "$root/skills" && fail "em-dash in prose (lines above)"

for dir in "$root"/skills/*/; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"; head="$(front "$dir/SKILL.md")"
  grep -qx "name: $name" <<<"$head" || fail "skill $name: front matter name must match the folder"
  grep -q '^description: .' <<<"$head" || fail "skill $name: no description"
  [ -f "$dir/agents/openai.yaml" ] || fail "skill $name: no agents/openai.yaml"
  [ "$(bytes "$dir/SKILL.md")" -lt 4000 ] || fail "skill $name: keep it under 4000 bytes"
done

[ "$errors" -eq 0 ] || { echo "$errors error(s)" >&2; exit 1; }
echo "ok"
