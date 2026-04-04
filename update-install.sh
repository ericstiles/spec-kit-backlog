#!/usr/bin/env bash
# Reinstall the backlog extension in one or more spec-kit projects.
#
# Usage:
#   ./update-install.sh /path/to/project [/path/to/project2 ...]
#
# If no projects are given, updates in the current directory.

set -euo pipefail

EXTENSION_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

targets=("${@:-$(pwd)}")

for project in "${targets[@]}"; do
  if [ ! -d "$project/.specify" ]; then
    echo "⚠  Skipping $project — not a spec-kit project"
    continue
  fi

  echo "🔄 Updating backlog extension in $project ..."
  pushd "$project" > /dev/null

  echo "y" | specify extension remove backlog 2>/dev/null || true
  specify extension add --dev "$EXTENSION_DIR"

  popd > /dev/null
  echo "✓ Done: $project"
  echo ""
done
