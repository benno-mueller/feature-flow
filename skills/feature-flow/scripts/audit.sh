#!/usr/bin/env bash
# feature-flow setup audit (read-only). Run from the project root.
# Usage: bash audit.sh [path/to/feature-flow/SKILL.md]
# Prints one finding per line; prints "no findings" if everything is consistent.

skill_md=${1:-}
dir=docs/features
index=$dir/INDEX.md
n=0
finding() { echo "- $*"; n=$((n + 1)); }

lines() { wc -l < "$1" | tr -d ' '; }

# Lengths
[ -f CLAUDE.md ] && [ "$(lines CLAUDE.md)" -gt 150 ] && finding "CLAUDE.md has $(lines CLAUDE.md) lines (limit 150)"
[ -n "$skill_md" ] && [ -f "$skill_md" ] && [ "$(lines "$skill_md")" -gt 200 ] && finding "SKILL.md has $(lines "$skill_md") lines (limit 200)"

if [ ! -f "$index" ]; then
  finding "$index missing"
  echo "${n} finding(s)"; exit 0
fi

# Specs <-> index
specs=$(ls "$dir"/F[0-9][0-9]-*.md 2>/dev/null | grep -vE -- '-(architecture|plan|verification)\.md$')
for s in $specs; do
  id=$(basename "$s" | cut -d- -f1)
  grep -qE "^\|[[:space:]]*$id[[:space:]]*\|" "$index" || finding "$s has no index entry"
done
for id in $(grep -oE '^\|[[:space:]]*F[0-9]{2}[[:space:]]*\|' "$index" | grep -oE 'F[0-9]{2}'); do
  ls "$dir/$id"-*.md 2>/dev/null | grep -qvE -- '-(architecture|plan|verification)\.md$' || finding "index entry $id has no spec file"
done

# ACs -> plan task, red test, report row
for s in $specs; do
  id=$(basename "$s" | cut -d- -f1)
  plan=$dir/$id-plan.md
  report=$dir/$id-verification.md
  status=$(grep -E "^\|[[:space:]]*$id[[:space:]]*\|" "$index" | awk -F'|' '{gsub(/ /,"",$4); print $4}')
  for ac in $(grep -E "$id-AC[0-9]{2}" "$s" | grep -v 'dropped' | grep -oE "$id-AC[0-9]{2}" | sort -u); do
    case "$status" in idea|spec-approved|architecture-approved) continue ;; esac
    [ -f "$plan" ] && grep -q "$ac" "$plan" || finding "$ac has no plan task"
    [ -f "$plan" ] && grep -qE "Red $ac" "$plan" || finding "$ac has no recorded red test"
    case "$status" in in-verification|approved)
      [ -f "$report" ] && grep -qE "^\|[[:space:]]*$ac[[:space:]]*\|" "$report" || finding "$ac has no row in $report" ;;
    esac
  done
done

# architecture.md current?
if [ ! -f docs/architecture.md ]; then
  grep -q '| approved |' "$index" && finding "docs/architecture.md missing although features are approved"
elif git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  arch_ts=$(git log -1 --format=%ct -- docs/architecture.md 2>/dev/null)
  for id in $(grep -E '\|[[:space:]]*approved[[:space:]]*\|' "$index" | grep -oE 'F[0-9]{2}' | sort -u); do
    spec_ts=$(git log -1 --format=%ct -- "$dir/$id"-*.md 2>/dev/null)
    [ -n "$arch_ts" ] && [ -n "$spec_ts" ] && [ "$spec_ts" -gt "$arch_ts" ] && finding "docs/architecture.md older than approved feature $id"
  done
fi

# History instead of state
for f in CLAUDE.md "$index" $specs; do
  [ -f "$f" ] && grep -qE '\b20[0-9]{2}-[01][0-9]-[0-3][0-9]\b' "$f" && finding "$f contains dates (state, not history)"
done

[ "$n" -eq 0 ] && echo "no findings" || echo "${n} finding(s)"
