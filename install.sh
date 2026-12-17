#!/bin/sh
# Installs the Herdr desktop app and herdr-core from the files in releases/,
# using the official installer.
#   sh install.sh
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# The official installer reads HERDR_RELEASES_URL; point the manifests at local files.
cp -R "$here/releases" "$tmp/releases"
for m in "$tmp"/releases/*/latest.json; do
  sed "s|https://releases.herdr.dev|file://$tmp/releases|g" "$m" > "$m.new" && mv "$m.new" "$m"
done
HERDR_RELEASES_URL="file://$tmp/releases" sh "$tmp/releases/app/install.sh"

# Turn off automatic updates and usage telemetry.
conf="${XDG_CONFIG_HOME:-$HOME/.config}/herdr-app/settings.json"
if [ -e "$conf" ]; then
  echo "Left $conf as it is; add \"updates\": \"off\" and \"telemetry\": false to it if you want them."
else
  mkdir -p "$(dirname "$conf")"
  printf '{\n  "updates": "off",\n  "telemetry": false\n}\n' > "$conf"
fi
