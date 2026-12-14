#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGIN_DEST="$HOME/.gemini/config/plugins/editor-os"
BIN_DEST="$PLUGIN_DEST/bin/editor-os-mcp"
RELEASE_BASE="https://github.com/mohamed-ali-amaira/editor-os-client/releases/download/v0.2.0"

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ffmpeg not found. Install it first with: brew install ffmpeg"
  exit 1
fi

ARCH="$(uname -m)"
case "$ARCH" in
  arm64) BIN_NAME="editor-os-mcp-darwin-arm64" ;;
  x86_64) BIN_NAME="editor-os-mcp-darwin-amd64" ;;
  *) echo "Unsupported macOS architecture: $ARCH"; exit 1 ;;
esac

mkdir -p "$PLUGIN_DEST/bin"
cp -R "$ROOT_DIR/plugin/"* "$PLUGIN_DEST/"

if [ -f "$ROOT_DIR/dist/$BIN_NAME" ]; then
  cp "$ROOT_DIR/dist/$BIN_NAME" "$BIN_DEST"
else
  echo "Downloading $BIN_NAME from release v0.2.0..."
  curl -fsSL "$RELEASE_BASE/$BIN_NAME" -o "$BIN_DEST"
fi
chmod 755 "$BIN_DEST"

cat > "$PLUGIN_DEST/mcp_config.json" <<CFG
{
  "mcpServers": {
    "editor-os": {
      "command": "$BIN_DEST",
      "args": []
    }
  }
}
CFG

echo "Installed Editor OS Studio plugin to $PLUGIN_DEST"
read -rp "Studio server URL (e.g. https://editor-os-api.up.railway.app): " SERVER_URL
read -rsp "Editor invite access key (eos_...): " ACCESS_KEY
echo
if [ -n "$SERVER_URL" ] && [ -n "$ACCESS_KEY" ]; then
  "$BIN_DEST" login "$SERVER_URL" "$ACCESS_KEY"
else
  echo "Skipped login. Run '$BIN_DEST login <SERVER_URL> <ACCESS_KEY>' or use the login tool in Antigravity."
fi
