# Write Tests

Generate tests for untested code.

## Steps

1. If `$ARGUMENTS` is provided, write tests for that specific file or module
2. Otherwise, find files without corresponding test files
3. Use the `test-writer` custom agent
4. Follow project testing conventions exactly
5. Run the tests to verify they pass
6. Report coverage summary
