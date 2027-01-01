#!/bin/bash
# Is the game up?
set -uo pipefail
u=https://pinetide.wanplexer.com
if grep -q "<title>Pine &amp; Tide" <<<"$(curl -fsSL --max-time 20 "$u" 2>&1)"; then echo "up    $u"; else echo "DOWN  $u"; exit 1; fi
