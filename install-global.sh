#!/usr/bin/env bash
# Installs the skills listed in SKILLS.md (downloaded from their source repos) plus the rules in AGENTS.md,
# for Claude Code and Codex, for every project on this computer.
# Run from the repo root: bash install-global.sh   (safe to run again to update everything to latest)
set -euo pipefail
cd "$(dirname "$0")"

work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
mkdir -p ~/.claude/skills ~/.agents/skills ~/.codex
count=0

# Rows look like: | `name` | owner/repo | `path/in/repo` | date | purpose |
while IFS='|' read -r _ name repo path _; do
  name=$(echo "$name" | tr -d '` '); repo=$(echo "$repo" | tr -d ' '); path=$(echo "$path" | tr -d '` ')
  [[ "$repo" == */* && -n "$name" && -n "$path" ]] || continue
  dir="$work/${repo//\//__}"
  [ -d "$dir" ] || git clone -q --depth 1 "https://github.com/$repo.git" "$dir"
  [ -d "$dir/$path" ] || { echo "SKIP $name: $path not found in $repo" >&2; continue; }
  rm -rf ~/.claude/skills/"$name"
  cp -R "$dir/$path" ~/.claude/skills/"$name"
  ln -sfn ~/.claude/skills/"$name" ~/.agents/skills/"$name"   # Codex reads ~/.agents/skills
  echo "installed $name  ($repo @ $(git -C "$dir" rev-parse --short HEAD))"
  count=$((count+1))
done < <(grep -E '^\| `' SKILLS.md)

# Put the rules between markers so a re-run replaces them and anything else in the file is kept.
add_rules() {
  local f=$1
  touch "$f"
  awk '/<!-- my-skills start -->/{skip=1} !skip; /<!-- my-skills end -->/{skip=0}' "$f" > "$f.tmp"
  { cat "$f.tmp"; echo '<!-- my-skills start -->'; cat AGENTS.md; echo '<!-- my-skills end -->'; } > "$f"
  rm "$f.tmp"
}
add_rules ~/.claude/CLAUDE.md
add_rules ~/.codex/AGENTS.md

# earshot tool (the earshot skills need it). Must come from GitHub: the PyPI name belongs to another project.
if command -v python3 >/dev/null; then
  python3 -m pip install -q "earshot @ git+https://github.com/Leonxlnx/earshot" || echo "WARN: earshot tool not installed (pip failed)" >&2
else echo "WARN: python3 not found, earshot tool skipped" >&2; fi

echo "Done: $count skills + rules installed for Claude Code and Codex."
