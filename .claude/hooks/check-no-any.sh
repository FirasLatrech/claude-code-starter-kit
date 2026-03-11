#!/bin/bash
# PostToolUse hook — block usage of 'any' type in TypeScript files

FILE="$1"

# Only check TS/TSX files
if [[ "$FILE" != *.ts && "$FILE" != *.tsx ]]; then
  exit 0
fi

if [[ ! -f "$FILE" ]]; then
  exit 0
fi

# Check for : any, as any, <any> patterns (not in comments)
if grep -Pn '(?<!\/\/.*)(?<!\/\*.*)\b(:\s*any\b|as\s+any\b|<any>)' "$FILE" 2>/dev/null; then
  echo "ERROR: Found 'any' type in $FILE. Use 'unknown' and narrow instead."
  exit 1
fi

exit 0
