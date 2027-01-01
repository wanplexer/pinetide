#!/bin/bash
# Quick checks: the page is whole, the game's code can be read, every file it asks for is here, and nothing comes from another site.
set -euo pipefail
cd "$(dirname "$0")/.."
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
grep -q '</html>' index.html || { echo "index.html looks cut off."; exit 1; }
if grep -nE '(src|href)=.https?://' index.html; then echo "That comes from another site. Put a copy in assets/."; exit 1; fi
for f in $(grep -ohE 'assets/[A-Za-z0-9._-]+' index.html | sort -u); do [ -s "$f" ] || { echo "$f is missing."; exit 1; }; done
for f in .github/*.sh scripts/*.sh; do bash -n "$f"; done
.github/build.sh "$w/site"; ! grep -q "sha256-GAME_HASH" "$w/site/.htaccess"
node -e 'const s=require("fs").readFileSync("index.html","utf8"); let n=0; for (const m of s.matchAll(/<script>([\s\S]*?)<\/script>/g)) require("fs").writeFileSync(process.argv[1]+"/"+(n++)+".js", m[1]); if (!n) { console.error("There is no game in it."); process.exit(1); }' "$w"
for f in "$w"/*.js; do node --check "$f"; done
echo "All good."
