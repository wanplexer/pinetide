#!/bin/bash
# Quick checks: the page is whole, the game's code can be read, and the script from another site can't be swapped for a newer one.
set -euo pipefail
cd "$(dirname "$0")/.."
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
grep -q '</html>' index.html || { echo "index.html looks cut off."; exit 1; }
grep -q 'three.js/r128/' index.html || { echo "three.js should be the fixed version, r128."; exit 1; }
node -e 'const s=require("fs").readFileSync("index.html","utf8"); let n=0; for (const m of s.matchAll(/<script>([\s\S]*?)<\/script>/g)) require("fs").writeFileSync(process.argv[1]+"/"+(n++)+".js", m[1]); if (!n) { console.error("There is no game in it."); process.exit(1); }' "$w"
for f in "$w"/*.js; do node --check "$f"; done
echo "All good."
