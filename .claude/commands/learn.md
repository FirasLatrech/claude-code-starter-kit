# Learn and Document a New Pattern

Capture knowledge from the current session into the appropriate documentation file.

## What to Capture

If `$ARGUMENTS` is provided, document that specific thing. Otherwise, reflect on the current session and identify:

1. **Gotchas** — Something that broke unexpectedly or had a non-obvious fix
2. **Conventions** — A pattern decision that should be standardized
3. **Dependencies** — A library behavior or config that future tasks need to know
4. **Workarounds** — A fix for a known issue (version conflict, platform quirk, etc.)
5. **Mistakes** — An error Claude made that a rule could prevent

## Where to Add

- **Project-wide convention** → Add to `CLAUDE.md`
- **Path-specific rule** → Add to `.claude/rules/<area>.md`
- **Cross-session memory** → Add to auto-memory `MEMORY.md`
- **Needs enforcement** → Create/update a hook in `.claude/hooks/`

## Steps

1. Identify what was learned
2. Determine the right target file
3. Read the target file to check if it's already documented
4. If NOT already documented, propose the addition to the user
5. Wait for user approval
6. Add the knowledge in the same style as existing entries
7. Keep additions concise — one line per rule
