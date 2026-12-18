#!/usr/bin/env bash
# Prépare adornment.art à partir de la revue publiée dans difiorini (dossier the-art-of-adornment).
# Usage : preparer.sh <dossier de la revue> <dossier du site>
set -euo pipefail
rm -rf "$2"; mkdir -p "$2"; cp -R "$1"/. "$2"/
sed -i 's#<base href="/the-art-of-adornment/">#<base href="/">#' "$2/index.html"
grep -q '<base href="/">' "$2/index.html"
echo adornment.art > "$2/CNAME"
cat > "$2/404.html" <<'H'
<!doctype html><html lang="fr"><head><meta charset="utf-8"><title>The Art of Adornment</title>
<script>var p=location.pathname.replace(/\/+$/,'').replace(/^\/the-art-of-adornment/,'');location.replace('/'+(/^\/[a-z0-9-]{1,80}$/.test(p)?'?p='+encodeURIComponent(p):'')+location.hash);</script>
</head><body></body></html>
H
