# DIRECTORY-level CLAUDE.md (applies when working inside src/api/)

- Every handler is `async` and uses try/catch.
- Return errors as `{ error: { category, isRetryable, message } }`.
- Never log full customer records.
