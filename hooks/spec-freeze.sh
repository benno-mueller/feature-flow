#!/usr/bin/env bash
# feature-flow: the spec is frozen while its feature is in-build.
# Asks the user before Claude edits such a spec. Silent (no decision) for every other file.
input=$(cat)
path=$(printf '%s' "$input" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n 1 | sed 's/.*"\([^"]*\)"$/\1/')
case "$path" in
  */docs/features/F[0-9][0-9]-*.md) ;;
  *) exit 0 ;;
esac
name=$(basename "$path" .md)
case "$name" in
  *-architecture|*-plan|*-verification) exit 0 ;;
esac
id=${name%%-*}
index="$(dirname "$path")/INDEX.md"
[ -f "$index" ] || exit 0
grep -E "^\|[[:space:]]*${id}[[:space:]]*\|" "$index" | grep -q 'in-build' || exit 0
printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"feature-flow: spec %s is frozen while the feature is in-build. Change it only with the user'"'"'s consent."}}\n' "$id"
