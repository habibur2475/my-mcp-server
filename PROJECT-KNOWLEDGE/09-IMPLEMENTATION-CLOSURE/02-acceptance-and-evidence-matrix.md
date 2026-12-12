# Acceptance and Evidence Matrix

**Status:** Partial execution evidence recorded. Passing CI applies only to the SQL and contract checks listed below; all other tests remain NOT RUN until separately evidenced.

## 1. Current verification boundary

The GitHub Actions workflow `.github/workflows/contract-and-migration-checks.yml` completed successfully for both migration files and the contract schemas in [run 48920556802](https://github.com/habibur2475/my-mcp-server/actions/runs/48920556802). It applied both SQL migrations, verified duplicate-application rejection for the foundation migration, verified exact DDL coverage of all 152 canonical tables, and ran SQL invariant tests on PostgreSQL 16, 17 and 18. OpenAPI 3.1 and event JSON Schema structural validation also passed. The application runtime, deployed environment and production-like staging environment are still absent. API runtime, event delivery, provider webhook signatures, UI, load, penetration, accessibility, DR, legal and Finance tests remain NOT RUN.

## 2. Database migration test cases

Run the SQL test file after applying the migration to a disposable PostgreSQL instance matching the approved target major version:

- Migration 1: apps/api/prisma/migrations/20261212000100_platform_foundation/migration.sql
- Migration 2: apps/api/prisma/migrations/20261212000200_domain_catalog/migration.sql
- Test: apps/api/prisma/tests/0001_platform_foundation.test.sql

| Test ID | Scenario | Expected result | Status |
|---|---|---|---|
| DB-001 | Apply both migrations to an empty database | All 152 canonical tables created without SQL error | PASS — CI run 48920556802, PostgreSQL 16/17/18 |
| DB-002 | Duplicate webhook provider_code + provider_event_id | Unique constraint rejects duplicate | PASS — CI, PostgreSQL 16/17/18 |
| DB-003 | Duplicate idempotency scope + key | Primary key rejects duplicate | PASS — CI, PostgreSQL 16/17/18 |
| DB-004 | Create a wallet account with exactly one owner | Insert succeeds | PASS — CI, PostgreSQL 16/17/18 |
| DB-005 | Create wallet account with both owners null or both set | Check constraint rejects insert | PASS — both invalid cases tested in CI, PostgreSQL 16/17/18 |
| DB-006 | Post a transaction with at least two same-currency entries and equal debit/credit totals | Deferred constraint accepts commit | PASS — CI, PostgreSQL 16/17/18 |
| DB-007 | Post an unbalanced transaction | Deferred constraint rejects commit | PASS — CI, PostgreSQL 16/17/18 |
| DB-008 | Post entries whose currency differs from the account currency | Deferred constraint rejects commit | PASS — CI, PostgreSQL 16/17/18 |
| DB-009 | Update or delete a posted ledger entry | Immutability trigger rejects mutation | PASS — update and delete tested in CI, PostgreSQL 16/17/18 |
| DB-010 | Add a new entry to an already-posted transaction | Immutability trigger rejects insert | PASS — CI, PostgreSQL 16/17/18 |
| DB-011 | Change a wallet account owner/currency after ledger activity | Account identity immutability trigger rejects update | PASS — owner and currency tested in CI, PostgreSQL 16/17/18 |
| DB-012 | Reconciliation item references a missing run | Foreign key rejects insert | PASS — CI, PostgreSQL 16/17/18 |
| DB-013 | Re-run foundation migration against a non-empty schema | Migration fails rather than silently hiding drift | PASS — CI run 48920556802, PostgreSQL 16/17/18 |
| DB-014 | Restore a backup containing these tables and validate constraints | Restore and consistency check succeed | NOT RUN |
| DB-015 | Canonical catalog table names vs executable DDL | Exactly 152 unique catalog tables have one CREATE TABLE statement | PASS — CI run 48920556802 |
| DB-016 | Draft and posted ledger-entry mutation attempts | UPDATE/DELETE rejected; entries can only be inserted into draft transactions | PASS — CI run 48920556802 |
| DB-017 | Audit logs and inventory movements mutation attempts | Append-only triggers reject UPDATE/DELETE | PASS — CI run 48920556802 |
| DB-018 | Subscription owner cardinality | Exactly one owner accepted; missing owner rejected | PASS — CI run 48920556802 |

The two migrations create all 152 catalog tables using the source-defined field list and explicit constraints. Fields marked NULL are nullable; unmarked fields are NOT NULL. No defaults, unlisted foreign keys, cascades or speculative indexes are invented. The catalog omits the role_id field declaration even though it appears in identity.role_permissions' composite primary key; the migration adds role_id UUID to satisfy that declared key and documents the correction. CI verifies syntax, table-name coverage and the listed invariants, but not data governance, ownership, query plans, Prisma parity or production suitability.

The wallet DDL enforces balanced posted entries and immutability. It does not implement a Finance-approved chart of accounts, available-funds calculation, overdraft/negative-balance policy, payout provider, tax, fee rules or production posting authorization. GATE-002 remains BLOCKED.

### Static contract validation evidence

| Test ID | Scenario | Result |
|---|---|---|
| CON-001 | Parse and validate OpenAPI 3.1 document | PASS — CI run 48920556802 |
| CON-002 | Validate the event JSON Schema against JSON Schema Draft 2020-12 | PASS — CI run 48919375824 |

These checks validate contract-document structure only. They do not prove API implementation behavior or that sample event payloads are emitted/consumed correctly. See the linked [CI run](https://github.com/habibur2475/my-mcp-server/actions/runs/48920556802).

## 3. API contract tests

OpenAPI baseline: packages/contracts/openapi/openapi.yaml

| Test ID | Scenario | Expected result | Status |
|---|---|---|---|
| API-001 | Valid social post request with source-defined permission | 201 response; author is derived from verified identity | NOT RUN |
| API-002 | Client attempts to submit author/owner/moderation fields | Unknown fields rejected; server-owned fields ignored or rejected according to approved validation policy | NOT RUN |
| API-003 | Social post exact retry with same idempotency key and request hash | Original outcome returned; no duplicate post | NOT RUN |
| API-004 | Same idempotency key with different request hash | 409 conflict | NOT RUN |
| API-005 | Feed visibility/block/mute filtering | Unauthorized/private/blocked content absent before ranking | NOT RUN |
| API-006 | Feed cursor reused by another user/filter or tampered | Request rejected or safely restarted according to approved cursor policy | NOT RUN |
| API-007 | Checkout client submits price/tax/total | Request schema rejects unknown fields; server prices all totals | NOT RUN |
| API-008 | Checkout duplicate request/provider timeout | Idempotent pending/reconciliation state; no duplicate order/payment | NOT RUN |
| API-009 | Buyer reads own order | 200 with approved order projection | NOT RUN |
| API-010 | User reads another buyer's order without scoped store permission | 403 or non-disclosing 404 per approved policy | NOT RUN |
| API-011 | Payout requested while GATE-002 is closed | Feature remains disabled; no provider call or ledger posting | NOT RUN |
| API-012 | Invalid identity issuer/audience/expiry | 401; no business action | NOT RUN |
| API-013 | Rate limit exceeded | 429 with approved retry metadata | NOT RUN |
| API-014 | Error response | Stable code/message/details/traceId; no SQL, stack trace, secret or private data | NOT RUN |

The OpenAPI schemas are proposed. Order detail fields, checkout order-summary shape, feed limit maximum, exact permission codes (except the source-defined social post example), rate limits, cache policy and detailed error catalogue require owner approval before implementation.

## 4. Event and webhook contract tests

Event schema: packages/contracts/events/platform-events.schema.json

| Test ID | Scenario | Expected result | Status |
|---|---|---|---|
| EVT-001 | Each of the five registered event types validates against its schema | Valid event accepted | NOT RUN |
| EVT-002 | Unknown event type or unsupported schema version | Quarantined/rejected; not silently processed | NOT RUN |
| EVT-003 | Business row and outbox row in one transaction | Either both commit or neither commits | NOT RUN |
| EVT-004 | Same event delivered twice | Inbox dedupe prevents duplicate side effect | NOT RUN |
| EVT-005 | Consumer crashes before durable handling | Event remains eligible for safe retry | NOT RUN |
| EVT-006 | Consumer crashes after durable handling but before acknowledgement | Redelivery does not duplicate side effect | NOT RUN |
| EVT-007 | Poison event | Sanitized failure recorded, alert raised, audited redrive required | NOT RUN |
| EVT-008 | Replay by unauthorized operator | Denied and audited | NOT RUN |
| EVT-009 | Event payload includes email, phone, token, raw message or KYC data | Schema/privacy validation rejects or redacts it | NOT RUN |
| WH-001 | Provider webhook invalid signature | Rejected before parsing or business state mutation | NOT RUN |
| WH-002 | Provider webhook stale timestamp/replay | Rejected according to selected provider's verified protocol | NOT RUN |
| WH-003 | Duplicate provider event | Durable inbox uniqueness gives idempotent acknowledgement | NOT RUN |
| WH-004 | Out-of-order provider callback | Current provider/object state is reconciled; terminal state does not regress | NOT RUN |
| WH-005 | Provider timeout or contradictory statement | Pending/reconciliation exception; no blind retry or false settlement | NOT RUN |

Provider signature header, algorithm, timestamp tolerance, retry thresholds, retention and selected transport are intentionally unresolved until a provider is selected and reviewed.

## 5. Security, privacy and product acceptance

| Test ID | Scenario | Expected result | Status |
|---|---|---|---|
| SEC-001 | Cross-user and cross-tenant object access | Denied server-side; no data leakage | NOT RUN |
| SEC-002 | User attempts role/permission escalation | Denied; audit event recorded | NOT RUN |
| SEC-003 | Scoped staff member accesses another organization/account | Denied | NOT RUN |
| SEC-004 | Grant revoked while access is cached | Revocation takes effect within the approved bound | NOT RUN |
| SEC-005 | Sensitive fields appear in logs/events/errors | No secret or unnecessary PII leakage | NOT RUN |
| SEC-006 | KYC document access | Least privilege, audited read and approved retention | NOT RUN |
| PRIV-001 | Access/export/correction/deletion request | Approved workflow executes with legal-hold and financial-retention safeguards | NOT RUN |
| PRIV-002 | Consent withdrawal and marketing suppression | Future non-essential marketing processing stops according to approved policy | NOT RUN |
| UX-001 | Page loading/empty/error/denied/offline/retry states | Each approved Page ID has correct state and recovery behavior | NOT RUN |
| UX-002 | Keyboard, screen reader, focus, contrast, reduced motion and 320px reflow | Rendered-page accessibility checks pass | NOT RUN |
| E2E-001 | Sign-up → profile → post → feed → notification walking skeleton | End-to-end flow passes in a deployed test environment | NOT RUN |
| E2E-002 | Commerce browse → checkout → provider test callback → order state | State transitions are idempotent and reconciled; use sandbox only | NOT RUN |
| E2E-003 | Trust & Safety report → decision → appeal | Permission, evidence access, notifications and appeal history behave as approved | NOT RUN |

## 6. Performance, operations and release evidence

| Test ID | Scenario | Required evidence | Status |
|---|---|---|---|
| OPS-001 | Approved representative load test | Signed workload profile, environment, RPS/concurrency, p95/p99, error rate, bottleneck and cost | NOT RUN |
| OPS-002 | Database backup/PITR restore | Restore log, consistency queries, elapsed time and approved RPO/RTO comparison | NOT RUN |
| OPS-003 | Application rollback with expand migration | Prior app version remains compatible; rollback/forward-fix evidence | NOT RUN |
| OPS-004 | Outbox backlog and consumer recovery | Lag metrics, retry/replay evidence, alert and no duplicate side effect | NOT RUN |
| OPS-005 | Provider outage and webhook recovery | Failure simulation, reconciliation, support workflow and recovery evidence | NOT RUN |
| OPS-006 | Incident tabletop | Named responders, timeline, decisions, action items and sign-off | NOT RUN |
| OPS-007 | Accessibility/visual regression | Rendered pages, assistive technology and snapshot artifacts | NOT RUN |
| OPS-008 | Security assessment | Scope, findings, severity, remediation and retest report | NOT RUN |
| REL-001 | Production release gate | Product, Engineering, Security, SRE, Finance and Legal/Privacy approvals as applicable | NOT RUN |

Do not invent load targets, alert thresholds, retry limits, retention periods, RPO/RTO or error budgets. These must be approved from measured workload and business-impact analysis.

## 7. Evidence record template

Copy one record per executed test or approval:

- Test / Gate ID:
- Artifact / contract version:
- Repository commit SHA:
- Environment:
- PostgreSQL/runtime/provider version:
- Test command or external test-run URL:
- Started at (UTC):
- Completed at (UTC):
- Result: PASS / FAIL / BLOCKED / NOT RUN:
- Logs / report / screenshot / artifact URL:
- Defect or exception ID:
- Remediation:
- Retest commit and result:
- Reviewer name / role:
- Approval date (if approval):
- Notes:

A test can be marked PASS only when the actual run output and environment/build identity are linked. An approval can be marked APPROVED only when the accountable reviewer has supplied written sign-off.
