#!/bin/bash
# Artifact kaynağını GitHub Pages sürümüne çevirir ve gönderir. Kullanım: gh_yayinla.sh "mesaj"
set -e
S="$(cd "$(dirname "$0")" && pwd)"; D="/c/Appler/Fersan Uygunluk"
{ printf '%s\n' '<!doctype html>' '<html lang="tr">' '<head>' '<meta charset="utf-8">' '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">' '<meta name="robots" content="noindex, nofollow, noarchive">'; cat "$S/fersan_onizleme.html"; printf '\n</html>\n'; } > "$D/index.html"
cp "$S/fersan_onizleme.html" "$D/kaynak_artifact.html"; cp "$0" "$D/gh_yayinla.sh"
cd "$D"; git add -A; git commit -q -m "$1

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>"; git push -q; git log -1 --format=%h
