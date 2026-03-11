# Code Review

Run the code-reviewer agent on recent changes or a specific area.

## Steps

1. If `$ARGUMENTS` is provided, review that specific file or module
2. Otherwise, review all uncommitted changes (`git diff`)
3. Use the `code-reviewer` custom agent (read-only)
4. Check against all CLAUDE.md conventions
5. Present findings as a checklist with severity
6. Ask user which issues to fix
