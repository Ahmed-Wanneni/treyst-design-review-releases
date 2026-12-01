#!/usr/bin/env bash
# Installs (or updates) Treyst Design Review on this Mac:
#   curl -fsSL https://raw.githubusercontent.com/Ahmed-Wanneni/treyst-design-review-releases/main/install.sh | bash
# VERSION=v0.1.0 … | bash   installs that version instead of the latest.
set -euo pipefail
REPO="Ahmed-Wanneni/treyst-design-review-releases"
NAME="Treyst Design Review"
ASSET="Treyst-Design-Review-macOS.zip"

[[ "$(uname -s)" == Darwin ]] || { echo "Treyst Design Review runs on macOS only."; exit 1; }

if [[ -n "${VERSION:-}" ]]; then URL="https://github.com/$REPO/releases/download/$VERSION/$ASSET"
else URL="https://github.com/$REPO/releases/latest/download/$ASSET"; fi

# /Applications when it can be written to, else ~/Applications (no admin password needed).
DEST="/Applications"
[[ -w "$DEST" ]] || DEST="$HOME/Applications"
mkdir -p "$DEST"

TMP="$(mktemp -d)"
trap 'rm -rf "${TMP:?}"' EXIT
echo "Downloading $NAME…"
curl -fL --progress-bar -o "$TMP/$ASSET" "$URL"
ditto -x -k "$TMP/$ASSET" "$TMP/unzipped"
[[ -d "$TMP/unzipped/$NAME.app" ]] || { echo "The download doesn't contain $NAME.app."; exit 1; }

# Quit a running copy, then replace it.
pkill -x treyst-design-review 2>/dev/null && sleep 1 || true
rm -rf "${DEST:?}/$NAME.app"
ditto "$TMP/unzipped/$NAME.app" "$DEST/$NAME.app"
# The app isn't notarized by Apple yet: clear the download flag so macOS opens it.
xattr -dr com.apple.quarantine "$DEST/$NAME.app" 2>/dev/null || true
echo "Installed: $DEST/$NAME.app"

# What the app needs on this Mac.
echo
if command -v claude >/dev/null 2>&1 || [[ -x "$HOME/.local/bin/claude" ]]; then
  echo "✔ Claude Code is installed."
else
  echo "! Install Claude Code, then sign in once by typing 'claude' in Terminal:"
  echo "  https://docs.anthropic.com/en/docs/claude-code/setup"
fi
echo "• Connect Figma to Claude: https://claude.ai/settings/connectors"
if [[ -d "/Applications/Google Chrome.app" ]]; then echo "✔ Google Chrome is installed (for comparing with app links)."
else echo "• Install Google Chrome to compare designs with app links: https://www.google.com/chrome/"; fi

open "$DEST/$NAME.app"
