#!/bin/sh
# Installs the agent-company OpenCode configuration into ~/.config/opencode.
# Replaces any existing agents directory with this roster.
set -e
DEST="${HOME}/.config/opencode"
mkdir -p "$DEST"
cp opencode.json opencode.jsonc "$DEST/"
rm -rf "$DEST/agents"
cp -R agents "$DEST/agents"
echo "Installed. Start opencode, then run /connect to sign in with your OpenCode account."
