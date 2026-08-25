#!/usr/bin/env bash
# make-zip.sh — build a self-contained, shippable synaptic-transmission.zip.
# The engine is bundled inside the engine/ folder — no external dependencies needed.
# Usage:  ./make-zip.sh
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAGE="$(mktemp -d)/synaptic-transmission"
OUT="$KIT_DIR/synaptic-transmission.zip"

mkdir -p "$STAGE"

# Copy the entire project (engine/ is already inside, no vendoring needed)
rsync -a \
  --exclude '.git' \
  --exclude 'vendor' \
  --exclude 'synaptic-transmission.zip' \
  --exclude '.DS_Store' \
  --exclude '.obsidian' \
  --exclude '*.bak' \
  "$KIT_DIR/" "$STAGE/"

chmod +x "$STAGE/install.sh" "$STAGE/make-zip.sh" "$STAGE/tools/scaffold.sh" 2>/dev/null || true

( cd "$(dirname "$STAGE")" && zip -rq "$OUT" "synaptic-transmission" )
echo "✓ built $OUT"
echo "  ship it.  recipient: unzip synaptic-transmission.zip && cd synaptic-transmission && ./install.sh"
