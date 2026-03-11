#!/bin/bash
# PreToolUse hook — blocks dangerous bash commands
# Exit code 2 = BLOCK the command. stderr = error message shown to Claude.

INPUT=$(cat)
CMD=$(echo "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

# No command = not a Bash tool call, allow
if [[ -z "$CMD" ]]; then
  exit 0
fi

# Block rm -rf on root or home
if echo "$CMD" | grep -qE 'rm\s+-rf\s+(/|~|\$HOME)'; then
  echo "BLOCKED: Refusing to delete root or home directory" >&2
  exit 2
fi

# Block force push to main/master
if echo "$CMD" | grep -qE 'git\s+push\s+--force.*\s*(main|master)'; then
  echo "BLOCKED: Force push to main/master is not allowed" >&2
  exit 2
fi

# Block piping remote scripts to shell
if echo "$CMD" | grep -qE '(curl|wget).*\|\s*(sh|bash|zsh)'; then
  echo "BLOCKED: Piping remote scripts to shell is dangerous" >&2
  exit 2
fi

# Block git reset --hard without target
if echo "$CMD" | grep -qE 'git\s+reset\s+--hard\s*$'; then
  echo "BLOCKED: git reset --hard without a target. Specify a commit or branch." >&2
  exit 2
fi

# Block dropping database tables
if echo "$CMD" | grep -qiE 'DROP\s+(TABLE|DATABASE)'; then
  echo "BLOCKED: DROP TABLE/DATABASE detected. Use migrations instead." >&2
  exit 2
fi

exit 0
