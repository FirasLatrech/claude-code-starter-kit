# Audit Documentation for Gaps

Scan the codebase and compare against documentation to find undocumented patterns.

## Steps

1. Read ALL documentation files (CLAUDE.md, rules, conventions)

2. Scan the actual codebase for:
   - **Undocumented dependencies** — packages not mentioned in docs
   - **Undocumented patterns** — recurring code patterns with no convention
   - **Undocumented env vars** — variables used but not in .env.example
   - **Stale documentation** — rules that reference things that no longer exist
   - **Missing docs** — modules with no documentation

3. Present findings as a checklist:
   ```
   ## Gaps Found
   - [ ] Gap 1: description -> suggested target file
   - [ ] Gap 2: description -> suggested target file
   ```

4. Ask user which gaps to fill
5. Update the relevant files for approved items only
