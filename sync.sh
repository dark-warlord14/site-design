#!/usr/bin/env bash
# Copy the shared design files into a site.
# Usage: ./sync.sh /path/to/site/public/design
set -euo pipefail
dest="${1:?Give the folder to copy into, for example ../aivault-homepage/public/design}"
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$dest"
cp "$here/tokens.css" "$here/components.css" "$here/theme.js" "$dest/"
cp "$here/favicon.svg" "$here/favicon-32.png" "$here/apple-touch-icon.png" "$dest/"
git -C "$here" rev-parse --short HEAD > "$dest/VERSION" 2>/dev/null || echo "unknown" > "$dest/VERSION"
echo "Copied tokens.css, components.css, theme.js and the icon files to $dest (version $(cat "$dest/VERSION"))"
