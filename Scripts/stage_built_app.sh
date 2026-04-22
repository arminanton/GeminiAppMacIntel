#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DERIVED_DATA="${DERIVED_DATA:-$ROOT_DIR/Build/DerivedData}"
STAGE_DIR="${STAGE_DIR:-$ROOT_DIR/Build/Staged}"
OPEN_AFTER_STAGE="${OPEN_AFTER_STAGE:-0}"

APP_PATH="$(find "$DERIVED_DATA" -type d -name 'GeminiIntel.app' | head -n 1 || true)"

if [[ -z "$APP_PATH" ]]; then
  echo "Could not find GeminiIntel.app under $DERIVED_DATA"
  echo "Run a successful build first."
  exit 1
fi

mkdir -p "$STAGE_DIR"
rm -rf "$STAGE_DIR/GeminiIntel.app"
cp -R "$APP_PATH" "$STAGE_DIR/GeminiIntel.app"

echo "Staged app: $STAGE_DIR/GeminiIntel.app"

if [[ "$OPEN_AFTER_STAGE" == "1" ]]; then
  open "$STAGE_DIR/GeminiIntel.app"
fi
