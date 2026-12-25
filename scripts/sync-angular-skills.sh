#!/usr/bin/env bash
# Replaces the vendored official Angular skills with the latest upstream copy.
# If anything changed, it also bumps the plugin's patch version, because
# installed copies only update when the version changes.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

git clone --quiet --depth 1 https://github.com/angular/skills.git "$tmp/skills"
curl -sfL https://raw.githubusercontent.com/angular/angular/main/LICENSE -o "$tmp/LICENSE"

skills=(angular-developer angular-new-app)
for skill in "${skills[@]}"; do
  [[ -f "$tmp/skills/$skill/SKILL.md" ]] || { echo "Missing upstream skill: $skill" >&2; exit 1; }
done

changed=false
for skill in "${skills[@]}"; do
  if ! diff -rq "$tmp/skills/$skill" "$root/skills/$skill"; then
    changed=true
    rm -rf "${root:?}/skills/$skill"
    cp -r "$tmp/skills/$skill" "$root/skills/$skill"
  fi
done

if [[ "$changed" == false ]]; then
  echo "Angular skills are already up to date."
  exit 0
fi

cp "$tmp/LICENSE" "$root/third_party/angular/LICENSE"
git -C "$tmp/skills" rev-parse HEAD > "$root/third_party/angular/SKILLS_COMMIT"

node - "$root/.claude-plugin/plugin.json" <<'JS'
const fs = require('node:fs');
const file = process.argv[2];
const text = fs.readFileSync(file, 'utf8');
const [major, minor, patch] = JSON.parse(text).version.split('.').map(Number);
const next = `${major}.${minor}.${patch + 1}`;
fs.writeFileSync(file, text.replace(/("version":\s*")[^"]+/, `$1${next}`));
console.log(`Angular skills updated. Plugin version: ${next}`);
JS
