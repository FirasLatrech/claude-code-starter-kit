# Split Oversized File

Split a file that exceeds the 150-line limit.

## Steps

1. If `$ARGUMENTS` is provided, split that specific file
2. Otherwise, find all files over 150 lines
3. Use the `refactor-splitter` custom agent
4. Split by logical boundaries, preserving all exports
5. Fix all import paths across the codebase
6. Run typecheck to verify nothing broke
