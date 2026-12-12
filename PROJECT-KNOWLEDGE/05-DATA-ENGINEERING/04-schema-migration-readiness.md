# Schema Migration Readiness Register

> **Status: OPEN / NOT MIGRATION APPROVED.** This register operationalizes Documentation v4.0 Sections 16.3–16.15 and 37.2. The canonical table catalog lists 152 logical tables, but that does not mean 152 tables have complete, reviewed DDL. No migration should be merged solely from the catalog.

## Purpose and scope

Maintain one completed record per physical table before its migration is approved. The record is owned by the module/schema owner and reviewed by Platform/DBA, Security/Privacy where relevant, and Finance for financial tables. A table remains **OPEN** until all required evidence is attached.

## Per-table required record

Copy this block for each table in a migration review:

| Field | Required evidence |
|---|---|
| Table identity | Exact schema.table name; owning module; accountable owner; migration ID |
| Columns | Every column; PostgreSQL type; NULL/NOT NULL; explicit default or “no default”; generated/identity behavior |
| Keys and constraints | PK; local same-schema/same-shard FK; UNIQUE; CHECK; named constraints; partition/shard compatibility |
| Indexes | Index DDL; query pattern supported; EXPLAIN/workload evidence; unique/FK lookup coverage; approved hot-path composite/partial indexes |
| Data governance | Data class; tenant/owner/scope key; retention period/rule; deletion, anonymization and legal-hold behavior |
| Query contract | Canonical read/write patterns; filters/order/pagination; expected access path; transaction boundary |
| Lifecycle | Create dependencies; expand/backfill/validate/switch/contract plan; checkpoints; reconciliation; rollback or forward-fix |
| Seed requirements | Versioned idempotent upsert; owner and reason; approved reference data only; no secrets or guessed commercial/tax values |
| Verification | Prisma-generated SQL review; migration test; constraint tests; representative query plan; backup/restore evidence where risk requires |
| Approval | Schema owner; Platform/DB reviewer; Security/Privacy reviewer if sensitive; Finance reviewer if money/ledger; date and evidence links |

## Status definitions

- **OPEN:** one or more required fields/evidence items are absent.
- **IN REVIEW:** complete record and SQL submitted, reviewers have not approved.
- **APPROVED:** all required reviewers approved and tests/evidence are attached.
- **BLOCKED:** conflict, unsafe constraint, unresolved ownership, privacy/retention issue or failed test prevents migration.
- **DEFERRED:** table is outside the approved release/phase; no schema is created until the feature gate passes.

Do not mark a table APPROVED based on a logical catalog row, a successful application pre-check, or an untested generated migration.

## Source-grounded schema ownership register

The following ownership boundaries are specified in Section 37.2. They identify accountable schema domains, not approval of individual tables.

| Schema | Owner boundary from source | Migration status |
|---|---|---|
| identity | Users, profiles, auth mapping, devices, preferences, organizations, membership, roles | OPEN — per-table DDL evidence required |
| private_data | KYC documents and restricted PII | OPEN — privacy, encryption, access and retention review required |
| social | Posts, graph and chat | OPEN — per-table DDL evidence required |
| quiz | Quizzes, versions, attempts and answers | OPEN — per-table DDL evidence required |
| forum | Categories, threads, votes and reputation | OPEN — per-table DDL evidence required |
| commerce | Catalog, cart, checkout, orders, inventory, payment intents and refunds | OPEN — per-table DDL evidence required |
| wallet | Accounts, ledger, payout and reconciliation | BLOCKED for money movement — Finance/legal/provider gates; DDL review still required |
| billing | Plans, subscriptions, invoices, fees and tax profiles | OPEN — Finance/tax approval and per-table DDL evidence required |
| jobs | Companies, jobs, applications and contracts | OPEN — per-table DDL evidence required |
| stock_media | Assets, licenses, purchases and royalties | OPEN — per-table DDL evidence required |
| blog | Publications, posts, reading and earning snapshots | OPEN — per-table DDL evidence required |
| ads | Campaigns, placements, budget reservations and billing attribution | DEFERRED/OPEN — product, privacy, legal and Finance gates apply |
| support | Tickets | OPEN — privacy/retention and per-table DDL evidence required |
| trust_safety | Reports, cases and appeals | OPEN — evidence-access/retention and per-table DDL evidence required |
| platform | Outbox, inbox, idempotency, audit, notifications, config and module registry | OPEN — delivery, retention and per-table DDL evidence required |
| growth | Referral and affiliate records appear in the logical catalog | OPEN — reconcile ownership against the Section 37.2 owner list before migration |

**Ownership discrepancy to resolve:** the logical catalog includes `growth.*`, while the Section 37.2 prose owner list does not name a separate growth schema. Do not silently assign it to identity, ads or another owner. Product/Architecture must decide whether growth is an independently owned bounded context or belongs to another schema.

## Source-defined migration sequence

1. Create only required schemas, roles, grants and migration ledger; no optional extensions before approval.
2. Identity principal/profile/email/device and private-data boundary.
3. Organization membership, permission catalog and role assignments.
4. Platform idempotency/outbox/inbox/audit/notification foundation.
5. In-scope domain schemas in approved roadmap order.
6. Wallet accounts/ledger posting controls, billing and finance constraints before any money flow.
7. Indexes/partitions only from query and retention evidence.
8. Backfills with checkpoints, validation/reconciliation, then cutover.

Each release uses expand → backfill → validate → switch → later contract. Production recovery is application rollback/forward-fix, not destructive down-migration.

## Source-defined seed order

Permission codes → global roles and role-permission mapping → Finance-approved system ledger accounts/currency definitions → feature flags/module registry → reference taxonomies → non-production fixtures.

Seeds must be versioned idempotent upserts with owner/reason. No production demo users, guessed fee/rate/tax seed, credentials, payment provider or secret. Secrets belong in Secret Manager.

## Required special cases

### Webhook inbox
- Table: `platform.webhook_inbox`.
- Unique key: `(provider_code, provider_event_id)`.
- Pending-work index: `(state, next_attempt_at)`.
- Persist only required/redacted callback data or payload hash. Raw-body retention and access need privacy/security approval.

### Wallet reconciliation
- `wallet.reconciliation_runs` and `wallet.reconciliation_items` are required logical records.
- Reconciliation items use `PK(run_id, external_ref)`.
- Reconciliation does not replace the immutable double-entry ledger.

### Projections
Analytics, search, feed, counters and other projections are not financial authority. The wallet ledger remains the financial source of truth.

## Current audit outcome

- Logical table-name coverage: 152 catalog rows were previously checked; 149 names correspond to Section 16.5–16.11, plus three Section 37.2 webhook/reconciliation records.
- Field/constraint equivalence: **PARTIAL**. Only targeted spot corrections have been independently checked; no exhaustive field-by-field equivalence claim is made.
- Migration readiness: **OPEN / PARTIAL VALIDATION**. The proposed SQL migration covers ten platform delivery/wallet/reconciliation tables and passed GitHub Actions migration + invariant tests on PostgreSQL 16/17/18 (run [48919375824](https://github.com/habibur2475/my-mcp-server/actions/runs/48919375824)). This is not a production approval: confirm the actual Cloud SQL major version and obtain Platform/DB, Security/Privacy and Finance reviews. The other 142 catalog entries do not have complete reviewed DDL.
- Growth ownership: **NEEDS DECISION** because the catalog includes `growth.*` but the Section 37.2 owner prose omits a growth owner.
- No production migration is approved by this document.


## Proposed migration artifact and current limits

A first review candidate is now available at [Prisma foundation migration](../../apps/api/prisma/migrations/20261212000100_platform_foundation/migration.sql), with a rollback-safe test fixture at [foundation SQL tests](../../apps/api/prisma/tests/0001_platform_foundation.test.sql).

The candidate defines 10 tables across platform and wallet: outbox_events, inbox_dedup, idempotency_keys, webhook_inbox, accounts, ledger_transactions, ledger_entries, balance_projections, reconciliation_runs and reconciliation_items. It also defines deferred double-entry validation and immutability guards for posted ledger rows.

**Status remains IN REVIEW / NOT APPROVED.** This is not DDL for all 152 catalog entries. The candidate makes explicit design choices where the source omits nullability/defaults and selected checks; these choices require Platform/DB review. Wallet tables require Finance review. Available-funds/overdraft policy, chart of accounts, provider, fees, tax, payout rules and production authorization are not implemented. GATE-002 remains BLOCKED.

The SQL migration and invariant test file passed GitHub Actions on PostgreSQL 16, 17 and 18 (run [48919375824](https://github.com/habibur2475/my-mcp-server/actions/runs/48919375824)). This verifies only the ten-table candidate. Prisma schema parity, generated-client/build compatibility, actual Cloud SQL-version confirmation, staging rehearsal, backup/restore and reviewer sign-off remain outstanding. Do not run this migration in production until those gates close.
