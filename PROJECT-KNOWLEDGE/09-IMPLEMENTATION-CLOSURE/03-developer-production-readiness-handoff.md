# Developer Handoff — Production Readiness Closure

**Status:** HANDOFF / NOT PRODUCTION-APPROVED  
**Branch:** `implementation/closure-pack-v1`  
**Related PR:** [Draft PR #4](https://github.com/habibur2475/my-mcp-server/pull/4)  
**Existing SQL CI evidence:** [Workflow run 48920556802](https://github.com/habibur2475/my-mcp-server/actions/runs/48920556802)

## 1. Purpose

This document assigns the remaining engineering and governance work required before the source-derived PostgreSQL migrations can be considered for production release. It is a developer handoff, not an approval, deployment instruction, or claim that the outstanding work has been completed.

**Do not run these migrations against production until every applicable release gate below has objective evidence and written approval.**

## 2. Verified baseline

The repository currently contains two ordered SQL migrations:

1. `apps/api/prisma/migrations/20261212000100_platform_foundation/migration.sql` — 10 platform/wallet tables.
2. `apps/api/prisma/migrations/20261212000200_domain_catalog/migration.sql` — 142 domain tables.

The CI run above applied both migrations on PostgreSQL 16, 17 and 18, checked duplicate-application rejection, checked exact coverage of the 152 canonical table names, ran the SQL invariant tests, and validated the OpenAPI and event JSON Schemas.

This proves the tested SQL baseline works on those CI PostgreSQL versions. It does **not** prove compatibility with the deployed Cloud SQL instance, Prisma parity, staging safety, backup recovery, production performance, or security/legal/finance approval.

At the time this handoff was prepared, the following paths were not present in the target branch:
- `apps/api/prisma/schema.prisma`
- `apps/api/package.json`

Confirm the current branch contents before acting; do not assume Prisma is already configured or invent an ORM version/configuration.

## 3. Developer work items

### DEV-01 — Establish ORM and migration strategy

- Confirm whether Prisma is the approved application data-access layer for this API and identify the intended Prisma version and package/workspace location.
- Inspect the existing workspace manifests, lockfile, API source and CI conventions before adding configuration.
- Decide and document one authoritative migration workflow. Do not allow Prisma Migrate and hand-maintained SQL to drift or independently modify the same schema.
- If Prisma is retained, create a complete `schema.prisma` representing all 152 SQL tables, schemas, fields, PostgreSQL types, nullability, primary/unique/check constraints where Prisma supports them, relations only where explicitly approved, and database-native objects where Prisma cannot represent them.
- Preserve database-only behavior (triggers, deferred constraints, partial indexes, append-only guards) in reviewed SQL migrations; document the division of responsibility.
- Do not fabricate missing catalog attributes. Record unresolved items as blockers and obtain owner decisions.

**Acceptance evidence:** reviewed schema-to-database parity report; Prisma schema validation; generated client succeeds from a clean install; API typecheck/build/tests succeed; generated-client and migration workflow are reproducible in CI.

### DEV-02 — Confirm the real Cloud SQL PostgreSQL version

- Identify the exact GCP project, Cloud SQL instance and database environment through approved access.
- Record the instance's configured database major version from Cloud SQL metadata and verify the connected server version using a read-only SQL query such as `SHOW server_version;`.
- Compare the exact major/minor version and enabled capabilities with the migration SQL and application driver/ORM support matrix.
- Record instance name, region, version, date and evidence in the readiness register. Do not put credentials, connection strings, private keys or secret values in Git.

**Acceptance evidence:** sanitized Cloud SQL metadata and SQL version output; compatibility review signed by Platform/DB owner.

### DEV-03 — Complete table-level schema ownership and data governance

For every one of the 152 physical tables, complete the table-level specification register with:

- Exact schema/table name and accountable team/owner.
- Data classification and sensitive/PII fields.
- Tenant/owner key and authorization boundary.
- Retention period or event-based retention rule, deletion/anonymization and legal-hold behavior.
- Approved defaults, constraints, foreign-key actions and seed requirements.
- Query patterns, expected access paths, index definitions and write/storage costs.
- Shard/co-location key and cross-shard reference strategy.
- Reviewer names, decision date and evidence links.

Resolve the known `growth.*` ownership discrepancy explicitly. The catalog includes Growth tables, while the source ownership prose does not name a Growth schema owner. Do not silently assign Growth to another module.

**Acceptance evidence:** all table records completed; each domain owner accepts its tables; Security/Privacy and Finance reviews are recorded where applicable.

### DEV-04 — Review indexes and query plans

- Derive indexes from actual approved application queries and expected access patterns, not from column lists alone.
- Check primary/unique/FK lookup coverage and hot-path feed, messaging, search, order, wallet, notification and outbox queries.
- Use representative, privacy-safe data and `EXPLAIN (ANALYZE, BUFFERS)`; capture before/after plans and latency where applicable.
- Review index storage, write amplification, vacuum impact and operational lock risk.
- For online index creation, use `CREATE INDEX CONCURRENTLY` in a migration step that is not run inside a transaction block; document deployment and rollback/forward-fix procedure.
- Add partitioning only after measured volume/query/retention evidence and an approved retention policy.

**Acceptance evidence:** query-to-index matrix, sanitized query plans, workload results and DBA approval.

### DEV-05 — Resolve foreign keys and sharding boundaries

- Enforce the documented rule: foreign keys only within the same module-owned schema and same shard.
- Identify every FK in the migrations and classify its schema/module/shard ownership.
- Do not add cross-module or cross-shard database FKs. Use stable reference IDs, API contracts, events, idempotency and reconciliation where appropriate.
- Define the shard key/co-location rules for user-, organization-, store- and conversation-owned data.
- Document how uniqueness is enforced when a unique key does not include the shard key; do not imply global uniqueness that the database cannot guarantee.
- Resolve the Growth ownership issue before finalizing its shard and data ownership model.

**Acceptance evidence:** approved FK inventory, shard/co-location decision record, cross-shard integrity/reconciliation design and Platform/DB sign-off.

### DEV-06 — Execute staging migration rehearsal

- Provision or identify an isolated staging database matching the verified production Cloud SQL major version and relevant extensions/settings.
- Confirm staging is disposable or has an approved backup before applying migrations.
- Apply migrations from a clean database using the exact release artifact and intended deployment identity.
- Test migration from the supported prior schema state as well as clean installation where applicable.
- Verify all 152 tables, constraints, triggers, indexes and migration history.
- Run SQL invariant tests and application integration/smoke tests against staging.
- Measure lock duration and migration runtime; inspect logs for warnings/errors.
- Rehearse application compatibility and the documented expand/backfill/validate/switch/contract sequence if existing data is involved.

**Acceptance evidence:** staging environment identity/version, immutable artifact/commit SHA, command/run logs, schema verification, test output, elapsed time, issues and reviewer sign-off.

### DEV-07 — Backup, restore and recovery rehearsal

- Confirm automated backup policy, encryption, retention, PITR/WAL availability and permitted cross-region copy policy with the platform owner.
- Agree service-specific Recovery Point Objective (RPO) and Recovery Time Objective (RTO); do not invent targets.
- Restore a backup/PITR recovery point into an isolated environment.
- Verify table counts or reconciled checksums, constraints, indexes, triggers, migration history and application read/write health.
- Measure recovery time and data-loss window; document operator steps, permissions, escalation and rollback/forward-fix path.
- Test recovery from a failed or interrupted migration without destructive production down-migration.

**Acceptance evidence:** restore log, recovery timestamp, integrity checks, measured RPO/RTO, incident/recovery runbook and Platform/SRE approval.

### DEV-08 — Security and privacy review

- Review least-privilege roles for application, worker, migration and operator access.
- Verify private networking, TLS, encryption at rest/backups, secret handling, KYC/private-data access controls and auditability.
- Test tenant isolation and authorization boundaries, including pooled-connection/RLS context behavior if RLS is used.
- Review data export, correction, deletion, anonymization, retention and legal-hold workflows.
- Review webhook payload retention/redaction, idempotency, replay protection and provider signature verification before enabling provider traffic.
- Run the organization's required security testing and remediate findings.

**Acceptance evidence:** threat model, access/grant matrix, security/privacy test results, remediation record and written Security/Privacy approval.

### DEV-09 — Finance approval and money-movement controls

- Review wallet chart of accounts, ledger semantics, available-funds/overdraft policy, reconciliation, fees, taxes, provider selection, payout rules, refunds, reversals and financial retention.
- Verify double-entry invariants, immutability, idempotency, authorization, audit trails and reconciliation procedures.
- Ensure no guessed commercial/tax values, live provider credentials or production seed data are introduced.
- Keep payout and all real-money movement disabled until Finance, Security and Legal/provider gates are approved and the complete end-to-end controls are tested.

**Acceptance evidence:** approved financial design and policies, reconciliation evidence, provider/legal review where applicable, and signed Finance approval.

## 4. Required approval record

The following approvals must be supplied by accountable human reviewers; a developer or automated CI job cannot self-approve them.

| Approval | Required evidence | Status |
|---|---|---|
| Schema/domain owners | Table ownership, data model, retention and query decisions | OPEN |
| Platform / DBA / SRE | PostgreSQL compatibility, schema, indexes, staging, backup and recovery | OPEN |
| Security | Threat model, least privilege, access controls and security tests | OPEN |
| Privacy / Legal | Data classification, retention, deletion, residency and legal holds | OPEN |
| Finance | Ledger, reconciliation, fees/tax/payout policy and money controls | OPEN |
| Product / Engineering release owner | Release scope, acceptance evidence and operational readiness | OPEN |

For each approval, record reviewer identity/team, scope, artifact/commit SHA, date, decision, conditions and evidence link. A blank template or verbal statement is not approval.

## 5. Release gate checklist

A production release request may be raised only after all applicable items are complete:

- [ ] Prisma strategy decided and documented.
- [ ] Full schema parity and generated-client verification pass (if Prisma is retained).
- [ ] Actual Cloud SQL PostgreSQL version confirmed and compatibility reviewed.
- [ ] All 152 table ownership, data classification and retention records completed.
- [ ] Index/query plans reviewed with representative workload evidence.
- [ ] Cross-schema/module/shard FK inventory and sharding strategy approved.
- [ ] Staging migration rehearsal passed on the target PostgreSQL major version.
- [ ] Backup/PITR restore and recovery rehearsal passed against approved RPO/RTO.
- [ ] Platform/DB/SRE approval recorded.
- [ ] Security and Privacy/Legal approvals recorded.
- [ ] Finance approval recorded for financial tables and money-related behavior.
- [ ] Application/runtime, integration and operational tests required for the release have passed.
- [ ] Release owner confirms all evidence and approves the specific commit/artifact.

## 6. Explicit safety controls

- **GATE-002: real-money movement remains BLOCKED.**
- Wallet payout, cash-out, live payment settlement and other real-money operations must not be enabled by configuration, deployment or manual database changes before the approvals above.
- Ads remain OFF unless separately approved.
- HRMS, LMS and Developer Platform remain deferred until their scope and approvals are complete.
- Do not run the current SQL migrations in production based solely on the successful CI run.
- Do not mark any test PASS without an actual run, environment/build identity and retained output.
- Do not mark any approval APPROVED without written sign-off from the accountable reviewer.

## 7. Existing source-of-truth documents

- [PostgreSQL Database Design](../05-DATA-ENGINEERING/01-postgresql-database-design.md)
- [Canonical Table Catalog](../05-DATA-ENGINEERING/03-canonical-table-catalog.md)
- [Schema Migration Readiness](../05-DATA-ENGINEERING/04-schema-migration-readiness.md)
- [Table-Level Schema Specification Register](../05-DATA-ENGINEERING/06-table-level-schema-specification-register.md)
- [Acceptance and Evidence Matrix](./02-acceptance-and-evidence-matrix.md)
- [Decisions and Approval Pack](./01-decisions-and-approval-pack.md)

**Final status: DEVELOPER HANDOFF READY / PRODUCTION APPROVAL OPEN.**
