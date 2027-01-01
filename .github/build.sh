#!/bin/bash
# Puts what goes on the site into a folder.   build.sh FOLDER
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p "$1"; cp -R assets index.html .htaccess "$1/"
hash=$(python3 -c 'import base64,hashlib,re; m=re.findall(r"<script>(.*?)</script>", open("index.html",encoding="utf-8",newline="").read(), re.S); assert len(m)==1, "there should be one script in the page"; print(base64.b64encode(hashlib.sha256(m[0].encode()).digest()).decode())')
python3 - "$1/.htaccess" "$hash" <<'PY'
import sys; f, h = sys.argv[1:]; s = open(f).read(); assert 'GAME_HASH' in s; i = s.rindex('GAME_HASH'); open(f, 'w').write(s[:i] + h + s[i + 9:])
PY
echo "{\"version\":\"${GITHUB_SHA:-local}\"}" > "$1/assets/version.json"
chmod -R u=rwX,go=rX "$1"
