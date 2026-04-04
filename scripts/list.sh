#!/usr/bin/env bash
# spec-kit-backlog: list all items in specs/backlog/
set -euo pipefail

BACKLOG_DIR="specs/backlog"

if [ ! -d "$BACKLOG_DIR" ]; then
  echo "📭 Your backlog is empty."
  echo ""
  echo "Add an item with: /speckit.backlog.add {name}"
  exit 0
fi

# Collect .md files
shopt -s nullglob
files=("$BACKLOG_DIR"/*.md)
shopt -u nullglob

if [ ${#files[@]} -eq 0 ]; then
  echo "📭 Your backlog is empty."
  echo ""
  echo "Add an item with: /speckit.backlog.add {name}"
  exit 0
fi

# Sort by Created date extracted from frontmatter, oldest first
declare -A file_dates
for file in "${files[@]}"; do
  date_val=$(grep -m1 "\*\*Created:\*\*" "$file" 2>/dev/null | sed 's/.*\*\*Created:\*\* *//' | tr -d '\r' || echo "0000-00-00")
  file_dates["$file"]="${date_val:-0000-00-00}"
done

# Sort files by date
IFS=$'\n' sorted_files=($(
  for f in "${!file_dates[@]}"; do
    echo "${file_dates[$f]} $f"
  done | sort | awk '{print $2}'
))
unset IFS

count=${#sorted_files[@]}
echo "📋 Spec Backlog — $count item(s)"
echo "─────────────────────────────────────────────"

for file in "${sorted_files[@]}"; do
  slug=$(basename "$file" .md)
  title=$(grep -m1 "^# " "$file" 2>/dev/null | sed 's/^# //' | tr -d '\r' || echo "$slug")
  created=$(grep -m1 "\*\*Created:\*\*" "$file" 2>/dev/null | sed 's/.*\*\*Created:\*\* *//' | tr -d '\r' || echo "unknown")
  overview=$(awk '/^## Overview/{found=1; next} found && /^## /{exit} found && /^<!--/{next} found && /^[[:space:]]*$/{next} found{gsub(/^[[:space:]]+|[[:space:]]+$/, ""); print; exit}' "$file" 2>/dev/null || echo "")

  echo ""
  echo "  $slug"
  echo "  Title:    ${title:-$slug}"
  echo "  Created:  ${created:-unknown}"
  echo "  Overview: ${overview:-(no overview yet)}"
done

echo ""
echo "─────────────────────────────────────────────"
echo "To promote an item: /speckit.backlog.promote {slug}"
echo "To add a new item:  /speckit.backlog.add {name}"
