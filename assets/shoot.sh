#!/bin/sh
# Renders the README screenshots offscreen, with demo content: a headless `tern serve` window runs
# assets/screenshot.txt once for Night Drive in dark appearance and once for Night Drive Light in light
# appearance, and the PNGs land in assets/. Your own Tern windows do not change.
#
# A headless window loads no user themes, so the script loads each theme as a CSS patch. A theme's
# rules count as !important, so the patch is a copy of the theme with !important on every declaration.
set -eu

repo="$(cd "$(dirname "$0")/.." && pwd)"
"$repo/scripts/check-themes.sh"
work="$(mktemp -d)"
trap 'for s in "$work"/*/tern.sock; do tern ctl --control "$s" quit >/dev/null 2>&1 || true; done; rm -rf "$work"' EXIT

# shoot <theme name> <appearance> <shot suffix>
shoot() {
	dir="$work/$1"
	mkdir -p "$dir"
	perl "$repo/assets/important.pl" "$repo/themes/$1.css" >"$dir/theme.css"
	sed "s|@THEME@|$dir/theme.css|; s|@REPO@|$repo|g; s|^appearance dark|appearance $2|; \
		s|themes/night-drive.css|themes/$1.css|; s|^shot \(.*\)|shot \1$3|" \
		"$repo/assets/screenshot.txt" >"$dir/screenshot.txt"
	tern serve --control "$dir/tern.sock" --out "$dir/shots" >"$dir/serve.log" 2>&1 &
	for _ in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20; do
		[ -S "$dir/tern.sock" ] && break
		sleep 0.3
	done
	tern ctl --control "$dir/tern.sock" --file "$dir/screenshot.txt" >"$dir/run.log"
	cp "$dir"/shots/serve/*.png "$repo/assets/"
}

shoot night-drive dark ""
shoot night-drive-light light "-light"
ls "$repo"/assets/*.png
