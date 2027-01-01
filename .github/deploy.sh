#!/bin/bash
# Uploads the game over SFTP. Run by the "Upload to Dreamhost" workflow, which sets these:
#   SFTP_HOST  SFTP_USER  SFTP_PASSWORD  SFTP_DIR (the web folder)  and, if you want it locked, SFTP_HOST_KEY
# It only ever adds and replaces files. It never deletes anything.
# It first makes sure the folder is this game's, or has no site in it.
set -euo pipefail
cd "$(dirname "$0")/.."
port="${SFTP_PORT:-22}"; dir="${SFTP_DIR%/}"; url=https://pinetide.wanplexer.com; w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
case "$dir$SFTP_HOST$SFTP_USER$port" in *[!A-Za-z0-9._/~-]*) echo "::error::SFTP_HOST, SFTP_USER and SFTP_DIR can only hold letters, numbers and . _ / ~ -"; exit 1;; esac
if [ -n "${SFTP_HOST_KEY:-}" ]; then echo "$SFTP_HOST_KEY" > "$w/hosts"
else
  # Dreamhost sometimes doesn't pick up the first time.
  for _ in 1 2 3 4; do ssh-keyscan -T 20 -p "$port" -t ed25519,ecdsa,rsa "$SFTP_HOST" > "$w/hosts" 2>/dev/null || true; [ ! -s "$w/hosts" ] || break; sleep 10; done
  [ -s "$w/hosts" ] || { echo "::error::Couldn't reach the server. Check SFTP_HOST."; exit 1; }
fi
.github/build.sh "$w/site"
export LFTP_PASSWORD="$SFTP_PASSWORD"
go() { lftp --norc -c "set cmd:fail-exit yes; set net:max-retries 3; set net:timeout 30; set sftp:auto-confirm no; set xfer:use-temp-file yes;
  set sftp:connect-program \"ssh -a -x -o StrictHostKeyChecking=yes -o UserKnownHostsFile=$w/hosts -o NumberOfPasswordPrompts=1\";
  open --env-password -u $SFTP_USER -p $port sftp://$SFTP_HOST; cd $dir; $1"; }
go "cls -1a" > "$w/there" || { echo "::error::Couldn't sign in, or the folder doesn't exist yet. Check SFTP_USER, SFTP_PASSWORD and SFTP_DIR."; exit 1; }
if grep -qE '^(\./)?(index\.php|wp-config\.php|wp-content/?|app/?)$' "$w/there"; then echo "::error::That folder has another site in it, so nothing was uploaded. Check SFTP_DIR."; exit 1; fi
if grep -qE '^(\./)?index\.html$' "$w/there" && ! grep -q '<title>Pine &amp; Tide' <<<"$(go "cat index.html")"; then echo "::error::That folder has another page in it, so nothing was uploaded. Check SFTP_DIR."; exit 1; fi
# The page is sent last, so nobody opens it while its files are still on the way.
go "mirror -R --transfer-all --parallel=2 $w/site/assets assets; put -O . $w/site/.htaccess; chmod 644 .htaccess; put -O . $w/site/index.html; chmod 644 index.html"
echo "Uploaded."; sleep 3
.github/live.sh "$url"
