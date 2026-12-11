# Coding and Implementation Rules

- Inspect repository patterns before changing code.
- Keep changes scoped; avoid unnecessary abstractions and duplication.
- Respect module boundaries and dependency direction.
- Use strict types and validate untrusted input.
- Enforce authorization server-side; deny by default.
- Use transactions/idempotency for state changes.
- Never mutate wallet balances outside ledger posting.
- Handle errors, retries and timeouts explicitly.
- Remove dead code; comments explain intent or non-obvious constraints.
- Test business rules, edge cases, permissions and concurrency.
- Run formatter, linter, type-check, tests and security checks.
- Update docs, migrations and history when contracts change.
- Never commit credentials or real personal data.