#!/bin/sh
# Fills ~/Pictures/herdr with one flat copy of every Omarchy wallpaper Herdr already has,
# named "<theme> - <file>" so same-named files from different themes don't collide.
# The wallpaper mod reads a single flat folder; Herdr's own copy is nested by theme.
set -eu
src="${HERDR_APP_HOME:-$HOME/.config/herdr-app}/backgrounds/omarchy"
dest="${1:-$HOME/Pictures/herdr}"
[ -d "$src" ] || { echo "no wallpapers at $src" >&2; exit 1; }
mkdir -p "$dest"
find "$src" -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.gif' -o -iname '*.bmp' -o -iname '*.webp' \) | while IFS= read -r f; do
  theme=$(basename "$(dirname "$f")")
  cp "$f" "$dest/$theme - $(basename "$f")"
done
# The picker's "no wallpaper" picture: fully clear, so the blurred desktop shows through (window_blur).
cp "${HERDR_APP_HOME:-$HOME/.config/herdr-app}/backgrounds/transparent.png" "$dest/"
echo "$(ls "$dest" | wc -l | tr -d ' ') pictures in $dest"
