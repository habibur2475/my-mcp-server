# Testing, QA and Release Management

Test layers: unit, integration, API/contract, end-to-end, security, performance, accessibility, localization, financial invariants, idempotency, concurrency and reconciliation.

CI gates: define mandatory formatting, lint, type-check, tests, security scan, migration and build thresholds. Candidate tools include ESLint, Prettier, SonarQube and GitHub Actions; tools detect only configured issue classes.

Release: versioning, release notes, feature flags, staged rollout, migration sequencing, smoke tests, rollback, hotfixes and post-deploy verification.

Definition of Done: reviewed code, passing CI, appropriate tests, no unresolved critical security issue without approved exception, migration/rollback plan, monitoring/runbook for critical behavior, product acceptance and updated docs.