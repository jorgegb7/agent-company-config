#!/bin/sh
# Installs the agent-company OpenCode configuration into ~/.config/opencode.
# Backs up existing config files first; replaces the agents directory.
set -eu
DEST="${HOME:?}/.config/opencode"
mkdir -p "$DEST"
for f in opencode.json opencode.jsonc; do
  if [ -f "$DEST/$f" ]; then
    cp "$DEST/$f" "$DEST/$f.bak"
  fi
  cp "$f" "$DEST/$f"
done
rm -rf "$DEST/agents"
cp -R agents "$DEST/agents"
echo "Installed. Previous configs (if any) were saved as *.bak in $DEST."
echo "Start opencode, then run /connect to sign in with your OpenCode account."
