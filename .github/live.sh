#!/bin/bash
# Is the real game up, whole, and locked down?   live.sh https://pinetide.wanplexer.com
set -euo pipefail
u=$1; w=$(mktemp -d); trap 'rm -rf "$w"' EXIT; bad=0
ok() { if "${@:2}"; then echo "ok    $1"; else echo "::error::$1"; bad=1; fi; }
curl -fsS -m 30 -D "$w/head" -o "$w/page" "$u/?$RANDOM" || { echo "::error::$u didn't open."; exit 1; }
ok "the page is the game" grep -q '<title>Pine &amp; Tide' "$w/page"
ok "strict headers" grep -qi "^content-security-policy: default-src 'none'.*sha256-[A-Za-z0-9+/]\{43\}=" "$w/head"
[ -z "${GITHUB_SHA:-}" ] || { curl -fsS -m 30 -o "$w/v" "$u/assets/version.json?$RANDOM"; ok "it's this version" grep -q "$GITHUB_SHA" "$w/v"; }
for f in $(grep -oE 'assets/[A-Za-z0-9._-]+' "$w/page" | sort -u); do ok "$f" curl -fsS -m 30 -o /dev/null "$u/$f"; done
ok "nothing from other sites" bash -c '! grep -qE "(src|href)=.https?://" "$1"' _ "$w/page"
exit $bad
