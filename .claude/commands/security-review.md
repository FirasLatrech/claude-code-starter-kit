# Security Review

Run the security-reviewer agent on the codebase or a specific area.

## Steps

1. If `$ARGUMENTS` is provided, focus on that area
2. Otherwise, review the entire codebase
3. Use the `security-reviewer` custom agent (read-only, cannot modify code)
4. Present findings organized by severity: Critical > Warning > Info
5. For each finding, suggest a fix but do NOT auto-apply
6. Ask user which fixes to implement
