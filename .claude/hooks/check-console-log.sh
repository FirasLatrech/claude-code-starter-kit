#!/bin/bash
# PostToolUse hook — block console.log in production code

FILE="$1"

# Only check TS/TSX/JS/JSX files
if [[ "$FILE" != *.ts && "$FILE" != *.tsx && "$FILE" != *.js && "$FILE" != *.jsx ]]; then
  exit 0
fi

# Skip test files
if [[ "$FILE" == *.spec.* || "$FILE" == *.test.* ]]; then
  exit 0
fi

if [[ ! -f "$FILE" ]]; then
  exit 0
fi

if grep -n 'console\.log' "$FILE" 2>/dev/null; then
  echo "ERROR: Found console.log in $FILE. Use a proper logger or remove it."
  exit 1
fi

exit 0
