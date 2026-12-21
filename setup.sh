#!/usr/bin/env bash
# Night Drive setup for Tern: links the theme and applies the window settings.
# Safe to run more than once. Run it inside a Tern pane, so that `tern ctl` finds the window.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
"$repo/scripts/check-themes.sh"
tern_dir="$HOME/Library/Application Support/Tern"
settings="$tern_dir/settings.json"

# 1. Themes: link the files, so edits in the repo reload live, and select Night Drive for dark and
#    Night Drive Light for light.
mkdir -p "$tern_dir/themes"
ln -sf "$repo/themes/night-drive.css" "$tern_dir/themes/night-drive.css"
ln -sf "$repo/themes/night-drive-light.css" "$tern_dir/themes/night-drive-light.css"
# Tern finds a new theme file within about a second, so wait before you select it.
sleep 2
tern ctl theme dark night-drive
tern ctl theme light night-drive-light

# 2. Window settings with ctl commands. Tern replaced the status line with the widget bar, so the
#    script places the status line's widgets only when the bar is empty, and keeps a bar you made.
tern ctl style islands
# Solid material: with no material key, Tern 0.9.58 draws the Clear glass at 60% opacity, which
# shows the desktop through the dusk frame.
tern ctl style solid
tern ctl padding 14
[ "$(tern ctl state | jq '.widgets.ids | length')" -gt 0 ] || tern ctl widgets classic

# 3. Cursor: no ctl command exists. A blinking block (blink is Tern's default, so no key).
#    Tern reads this change after `tern restart`.
tmp="$(mktemp)"
jq '.cursor = ((.cursor // {}) + {shape: "block"} | del(.blink))' "$settings" >"$tmp"
mv "$tmp" "$settings"

echo "Night Drive is set. Run 'tern restart' if the cursor is not a blinking block."
