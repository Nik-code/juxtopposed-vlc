#!/usr/bin/env bash
# Regenerates the app icon and the bundled logos from vlc-new.svg.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../../../.." && pwd)
svg="$here/vlc-new.svg"
set_dir=$(mktemp -d)/vlc-new.iconset
mkdir -p "$set_dir"
for size in 16 32 128 256 512; do
    rsvg-convert -w "$size" -h "$size" "$svg" -o "$set_dir/icon_${size}x${size}.png"
    rsvg-convert -w $((size * 2)) -h $((size * 2)) "$svg" -o "$set_dir/icon_${size}x${size}@2x.png"
done
iconutil -c icns "$set_dir" -o "$here/vlc-new.icns"
for size in 16 32 48 128 256; do
    [[ -f "$root/share/icons/${size}x${size}/vlc.png" ]] &&
        rsvg-convert -w "$size" -h "$size" "$svg" -o "$root/share/icons/${size}x${size}/vlc.png"
done
rsvg-convert -w 512 -h 512 "$svg" -o "$root/share/vlc512x512.png"
