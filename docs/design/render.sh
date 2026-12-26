#!/bin/sh
# Renders the README pictures from the HTML in this folder, at twice their display size.
# Needs Google Chrome, cwebp and sips (macOS). Usage: docs/design/render.sh
cd "$(dirname "$0")" || exit 1
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
shot() { # name width height
	"$CHROME" --headless=new --hide-scrollbars --force-device-scale-factor=2 \
		--default-background-color=00000000 --window-size="$2,$3" \
		--screenshot="$PWD/../$1.png" "file://$PWD/$1.html" 2>/dev/null
	cwebp -quiet -q 90 -alpha_q 100 "../$1.png" -o "../$1.webp" && rm "../$1.png"
}
shot banner 880 300
shot mascot 322 472

# The directory screenshot, 512 x 288 as Obsidian recommends
"$CHROME" --headless=new --hide-scrollbars --force-device-scale-factor=2 --window-size=800,450 \
	--screenshot="$PWD/screenshot-2x.png" "file://$PWD/screenshot.html" 2>/dev/null
sips -z 288 512 screenshot-2x.png --out ../../screenshot.png >/dev/null && rm screenshot-2x.png

