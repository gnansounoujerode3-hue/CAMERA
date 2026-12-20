#!/bin/sh
set -eu
cd "$(dirname "$0")"
expected=c36e4d2b5847ce21e4d75152a021663f06f42e36900ec8476917c8557dc1b848
for part in tplink-fr-essai.part00 tplink-fr-essai.part01 tplink-fr-essai.part02; do
  if [ ! -f "$part" ]; then echo "Fichier manquant : $part" >&2; exit 1; fi
done
output=tplink-fr-essai.apk
if [ -e "$output" ]; then echo "Le fichier $output existe déjà. Déplacez-le avant de recommencer." >&2; exit 1; fi
tmp=$(mktemp ./tplink-fr-essai.XXXXXXXX)
trap 'rm -f "$tmp"' EXIT HUP INT TERM
cat tplink-fr-essai.part00 tplink-fr-essai.part01 tplink-fr-essai.part02 > "$tmp"
if command -v sha256sum >/dev/null 2>&1; then actual=$(sha256sum "$tmp" | cut -d ' ' -f 1)
elif command -v shasum >/dev/null 2>&1; then actual=$(shasum -a 256 "$tmp" | cut -d ' ' -f 1)
else echo "Impossible de vérifier SHA-256 : installez sha256sum ou shasum." >&2; exit 1; fi
if [ "$actual" != "$expected" ]; then echo "Erreur : fichiers incomplets ou incorrects." >&2; exit 1; fi
mv "$tmp" "$output"
echo "APK assemblé et vérifié : $output"
