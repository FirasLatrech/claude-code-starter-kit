#!/bin/bash
# PostToolUse hook — check that edited files don't exceed 150 lines
# Customize MAX_LINES and EXEMPT_PATTERNS for your project

MAX_LINES=150
FILE="$1"

# Skip non-existent files
if [[ ! -f "$FILE" ]]; then
  exit 0
fi

# Skip non-TS/TSX files (customize for your stack)
if [[ "$FILE" != *.ts && "$FILE" != *.tsx && "$FILE" != *.js && "$FILE" != *.jsx ]]; then
  exit 0
fi

# Add exemptions here (e.g., auto-generated files)
# if [[ "$FILE" == *"generated"* ]]; then exit 0; fi

LINE_COUNT=$(wc -l < "$FILE" | tr -d ' ')

if [[ "$LINE_COUNT" -gt "$MAX_LINES" ]]; then
  echo "WARNING: $FILE has $LINE_COUNT lines (limit: $MAX_LINES). Split this file by concern."
  exit 1
fi

exit 0
