#!/bin/sh
# Downloads the latest Linux builds of the Herdr desktop app and herdr-core
# from releases.herdr.dev into releases/.
set -eu
cd "$(dirname "$0")"
src=https://releases.herdr.dev
rm -rf releases  # keep only the latest version

for part in app core; do
  mkdir -p "releases/$part"
  curl -fsSL "$src/$part/install.sh" -o "releases/$part/install.sh"
  curl -fsSL "$src/$part/latest.json" -o "releases/$part/latest.json"
  for arch in x86_64 aarch64; do
    url=$(tr -d '\n ' < "releases/$part/latest.json" |
      sed -n "s/.*\"linux-$arch\":{[^}]*\"url\":\"\([^\"]*\)\".*/\1/p")
    dest="releases/$part/${url#"$src/$part/"}"
    mkdir -p "$(dirname "$dest")"
    curl -fsSL "$url" -o "$dest"
  done
done
echo "Downloaded app $(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' releases/app/latest.json | head -1), core $(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' releases/core/latest.json | head -1)"
