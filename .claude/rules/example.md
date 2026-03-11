---
globs: "**/*.{ts,tsx}"
---

# Example Rule (TypeScript files)

This rule only loads when Claude works on TypeScript files.

## Customize This

Replace this with rules specific to your project. Examples:

### For a React project:
```markdown
---
globs: "src/components/**/*.tsx"
---
- Use functional components with hooks only
- Import UI components from shared library, never build custom
- Add loading states for all async data
```

### For a NestJS project:
```markdown
---
globs: "src/modules/**/*.ts"
---
- Use ConfigService for env vars, never process.env
- Every DTO needs @ApiProperty() + class-validator
- Check existence before update/delete
```

### For tests:
```markdown
---
globs: "**/*.{spec,test}.{ts,tsx}"
---
- Test behavior, not implementation
- Mock external deps, not internal logic
- Descriptive test names
```

Delete this file and create your own rules in `.claude/rules/`.
