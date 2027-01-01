#!/usr/bin/env bash
# Recopie la revue, déjà chiffrée, depuis difiorini.com/revue/.
# Usage : recuperer.sh <dossier du site> [adresse]
set -euo pipefail
base=${2:-https://difiorini.com/revue}
rm -rf "$1"; mkdir -p "$1"
curl -fsS --retry 3 "$base/liste.txt?$(date +%s)" -o /tmp/liste.txt
grep -qx 'sw-verrou.js' /tmp/liste.txt
! grep -qvE '^(x/[0-9a-f]{40}|CNAME|\.nojekyll|404\.html|index\.html|robots\.txt|sw-verrou\.js|verrou\.json)$' /tmp/liste.txt
v=$(date +%s)
awk -v b="$base" -v d="$1" -v v="$v" '{print "url = \"" b "/" $0 "?" v "\"\noutput = \"" d "/" $0 "\""}' /tmp/liste.txt > /tmp/curl.txt
curl -fsS --retry 3 --parallel --parallel-max 20 --create-dirs -K /tmp/curl.txt
test "$(find "$1" -type f | wc -l)" = "$(wc -l < /tmp/liste.txt)"
