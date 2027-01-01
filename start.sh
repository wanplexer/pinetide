#!/bin/sh
cd "$(dirname "$0")" || exit 1
open index.html 2>/dev/null || xdg-open index.html
