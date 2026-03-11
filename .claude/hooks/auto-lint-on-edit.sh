#!/bin/bash
# PostToolUse hook — auto-run linter on edited files
# Customize the lint command for your project

FILE="$1"

# Only process code files
if [[ "$FILE" != *.ts && "$FILE" != *.tsx && "$FILE" != *.js && "$FILE" != *.jsx ]]; then
  exit 0
fi

if [[ ! -f "$FILE" ]]; then
  exit 0
fi

# Customize this command for your linter:
# Biome:    bunx biome check --fix "$FILE"
# ESLint:   npx eslint --fix "$FILE"
# Prettier: npx prettier --write "$FILE"

# Default: try biome, fall back to nothing
if command -v bunx &>/dev/null && [[ -f "biome.json" || -f "biome.jsonc" ]]; then
  bunx biome check --fix "$FILE" 2>/dev/null || true
elif command -v npx &>/dev/null && [[ -f ".eslintrc.json" || -f ".eslintrc.js" || -f "eslint.config.js" ]]; then
  npx eslint --fix "$FILE" 2>/dev/null || true
fi

exit 0
