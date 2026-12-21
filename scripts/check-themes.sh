#!/bin/sh
# Fails when a theme has no color-scheme in its first bare :root rule. Tern reads a theme's
# appearance only from there: without it, Tern classes the theme as dark and drops it from the
# light slot. The picker swatches and OSC colors also come only from bare :root rules.
set -eu

repo="$(cd "$(dirname "$0")/.." && pwd)"
status=0
for theme in "$repo"/themes/*.css; do
	if ! awk '
		/^:root[[:space:]]*\{/ { inside = 1; next }
		inside && /^\}/ { exit 1 }
		inside && /^[[:space:]]*color-scheme:[[:space:]]*(light|dark);/ { found = 1; exit 0 }
		END { exit !found }
	' "$theme"; then
		echo "$theme: the first bare ':root {' rule has no color-scheme" >&2
		status=1
	fi
done
exit "$status"
