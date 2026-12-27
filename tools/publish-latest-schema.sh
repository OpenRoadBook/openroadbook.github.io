#!/usr/bin/env bash
set -euo pipefail
# Copies the latest versioned orb.schema.json into a target directory so the webserver
# can expose it at /schemas/orb.schema.json. Intended to run after `hugo` in CI.

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCHEMAS_DIR="$ROOT/static/schemas"

if [ ! -d "$SCHEMAS_DIR" ]; then
  echo "Schemas directory not found: $SCHEMAS_DIR" >&2
  exit 1
fi

# Find version directories, sort with version ordering, pick the last (latest).
latest_dir=$(find "$SCHEMAS_DIR" -maxdepth 1 -mindepth 1 -type d | sort -V | tail -n 1 || true)

if [ -z "$latest_dir" ]; then
  echo "No versioned schema directories found under $SCHEMAS_DIR" >&2
  exit 1
fi

src="$latest_dir/orb.schema.json"
if [ ! -f "$src" ]; then
  echo "Latest schema file not found: $src" >&2
  exit 1
fi

# Default destination is the site `public/` folder; allow override as first arg.
OUT_ROOT="${1:-$ROOT/public}"
dest="$OUT_ROOT/schemas/orb.schema.json"
mkdir -p "$(dirname "$dest")"
cp "$src" "$dest"
echo "Published schema: $src -> $dest"
