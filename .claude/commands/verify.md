# Verify Everything Works

Run the full verification suite to make sure nothing is broken.

## Steps (customize commands for your project)

1. Run linter — check for linting errors
2. Run typecheck — check for type errors
3. Run tests — run all tests
4. Run build — verify production build succeeds

## On Failure
- Fix any errors found
- Re-run the failing check
- Do NOT skip or silence errors
- If a test is flaky, investigate root cause — do not retry blindly
