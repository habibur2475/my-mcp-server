# Engineering Standards

Enforce strict typing, consistent formatting, linting, static analysis, test coverage policy, secure dependency management and code review.

Candidate tools: ESLint, Prettier, SonarQube and CI checks. Configure explicit failure thresholds; tools detect only what their rules cover and do not automatically make code correct.

Rules: avoid dead code and duplicate logic; comments explain intent or non-obvious constraints; validate untrusted input; handle errors explicitly; keep modules cohesive; document exceptions; run formatter, linter, type-check, tests and security checks before merge.