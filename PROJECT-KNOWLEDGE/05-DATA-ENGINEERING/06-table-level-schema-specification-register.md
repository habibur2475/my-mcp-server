# Table-Level Database Specification Register

**Source:** uploaded Documentation v4.0 (1).pdf, Sections 16.3–16.15 and 37.2  
**Related documents:** [PostgreSQL Database Design](01-postgresql-database-design.md), [Canonical Table Catalog](03-canonical-table-catalog.md), [Schema Migration Readiness](04-schema-migration-readiness.md)  
**Status:** OPEN — documentation register only; no executable migration is approved.

## 1. Purpose

The Canonical Table Catalog records 152 logical tables and source-described fields/constraints. This register tracks the additional evidence required to turn each logical table into a reviewed PostgreSQL migration specification.

A table appearing in the catalog does **not** mean its DDL is complete. The source explicitly requires every migration-ready table to define PostgreSQL column types, nullability, defaults, primary/foreign/unique/check constraints, indexes, owner, retention/data class and query pattern. The source does not define every one of these items for every table.

This register deliberately does not invent missing columns, defaults, FK relationships, index definitions, retention periods, partition keys, or data classifications.

## 2. Scope and current inventory

- Catalog rows checked from the current Markdown catalog: **152 unique table names**.
- The inventory comprises the Section 16.5–16.11 logical catalog plus the three Section 37.2 webhook/reconciliation records.
- Every table below remains **OPEN** until its own table-level record is completed, reviewed and approved.
- `growth.*` remains blocked from migration ownership assignment until DEC-006 is approved.
- `ads.*` remains subject to product, privacy, legal and Finance release gates.
- Wallet money movement remains blocked by the relevant Finance/legal/provider gates even after schema documentation is completed.

## 3. Required table-level specification

| Specification field | Required content |
|---|---|
| Identity | Exact schema.table, bounded-context owner, accountable individual/team, migration identifier, release/phase |
| Column inventory | Every column, exact PostgreSQL type, NULL/NOT NULL, explicit default or “no default”, generated/identity behavior, collation/precision where relevant |
| Keys | Primary key; candidate/business keys; uniqueness scope; partition-key implications |
| Relationships | Same-schema/same-shard FK only where the source and access pattern justify it; delete/update action; cross-schema references documented as API/event/reference-ID contracts, never invented FKs |
| Constraints | Named UNIQUE/CHECK constraints; state/value domain; nonnegative/range/consistency rules; database enforcement for business invariants |
| Indexes | Exact index definition, supported query, predicate, sort/cursor order, EXPLAIN evidence, write/storage cost |
| Distribution | User/organization/store/conversation ownership key; shard/co-location plan; no shard count without measured capacity evidence |
| Partitioning | Only with measured size/query/retention evidence; partition key, interval, creation/monitoring and global-uniqueness implications |
| Data governance | Classification, PII/sensitive fields, encryption/access boundary, retention rule, deletion/anonymization, legal hold, residency |
| Query contract | Read/write paths, filters, ordering, pagination, transaction boundary, consistency requirement, hot-key behavior |
| Lifecycle | Dependencies, expand/backfill/validate/switch/contract, checkpoint/reconciliation, rollback or forward-fix, lock impact |
| Seed behavior | Versioned idempotent upsert, approved owner/reason; no guessed prices, fees, tax values, provider IDs, credentials or secrets |
| Verification | Prisma-generated SQL review, migration test, constraint tests, query-plan evidence, backup/restore evidence when applicable |
| Approval | Schema owner, Platform/DB reviewer, Security/Privacy reviewer when relevant, Finance reviewer for money tables, decision date and evidence links |

### Table review record template

Copy this block into the relevant table's detailed specification before requesting migration approval:

```text
Table:
Schema owner:
Accountable reviewer:
Release / phase:
Migration ID:

Columns:
- name | PostgreSQL type | NULL/NOT NULL | default | notes

Primary key:
Foreign keys (same schema + same shard only):
Unique constraints:
Check constraints:
Indexes + query evidence:
Partitioning:
Distribution / shard key:
Data classification:
Sensitive fields and access roles:
Retention / deletion / legal hold:
Canonical read paths:
Canonical write paths:
Transaction / consistency boundary:
Backfill / validation / cutover:
Rollback or forward-fix:
Seed requirements:
Prisma SQL review:
Migration and constraint tests:
Approvals and evidence:
Status: OPEN | IN REVIEW | APPROVED | BLOCKED | DEFERRED
```

## 4. Source-content parity audit

A source-to-catalog comparison was performed against the current uploaded `Documentation v4.0 (1).pdf`, Sections 16.5–16.11 and the additional records in Section 37.2. The PDF contains **149 logical table names** in Sections 16.5–16.11; all 149 names are present in the Markdown catalog. The catalog contains **152 unique table entries** after adding the three Section 37.2 webhook/reconciliation records, with no duplicate names. The source-defined field lists, types, nullability markers, and explicitly stated constraints are carried into the catalog. The three additional Section 37.2 records are `platform.webhook_inbox`, `wallet.reconciliation_runs`, and `wallet.reconciliation_items`.

This closes the **logical source transcription and inventory check** for the current catalog. It does **not** close migration readiness: where the source omits a column detail, default, FK action, complete index, owner, retention/data class, query pattern, or approval, that item remains OPEN. Do not infer these details from the source's examples or from another table.

## 5. Inventory status by schema

The table list below is extracted from the current Canonical Table Catalog. **OPEN** means no claim is made that every required DDL field or approval is present.

### `identity` — Identity / Platform owner

| Table | Specification status | Next required action |
|---|---|---|
| `identity.users` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.profiles` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.user_emails` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.auth_identities` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.devices` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.user_preferences` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.organizations` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.organization_members` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.roles` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.permissions` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.role_permissions` | OPEN | Complete and review table-level DDL record before migration approval |
| `identity.role_assignments` | OPEN | Complete and review table-level DDL record before migration approval |

### `private_data` — Identity + Security/Privacy owner

| Table | Specification status | Next required action |
|---|---|---|
| `private_data.kyc_cases` | OPEN | Complete and review table-level DDL record before migration approval |
| `private_data.kyc_documents` | OPEN | Complete and review table-level DDL record before migration approval |

### `social` — Social domain owner (includes Messenger data)

| Table | Specification status | Next required action |
|---|---|---|
| `social.posts` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.post_media` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.comments` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.follow_edges` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.follow_edges_in` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.friend_requests` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.friendships` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.blocks` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.reactions` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.post_counters` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.groups` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.group_members` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.stories` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.conversations` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.conversation_members` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.messages` | OPEN | Complete and review table-level DDL record before migration approval |
| `social.message_attachments` | OPEN | Complete and review table-level DDL record before migration approval |

### `quiz` — Quiz domain owner

| Table | Specification status | Next required action |
|---|---|---|
| `quiz.quizzes` | OPEN | Complete and review table-level DDL record before migration approval |
| `quiz.quiz_versions` | OPEN | Complete and review table-level DDL record before migration approval |
| `quiz.questions` | OPEN | Complete and review table-level DDL record before migration approval |
| `quiz.question_options` | OPEN | Complete and review table-level DDL record before migration approval |
| `quiz.answer_keys` | OPEN | Complete and review table-level DDL record before migration approval |
| `quiz.attempts` | OPEN | Complete and review table-level DDL record before migration approval |
| `quiz.attempt_answers` | OPEN | Complete and review table-level DDL record before migration approval |
| `quiz.leaderboard_projection` | OPEN | Complete and review table-level DDL record before migration approval |
| `quiz.badges` | OPEN | Complete and review table-level DDL record before migration approval |
| `quiz.user_badges` | OPEN | Complete and review table-level DDL record before migration approval |

### `forum` — Forum domain owner

| Table | Specification status | Next required action |
|---|---|---|
| `forum.categories` | OPEN | Complete and review table-level DDL record before migration approval |
| `forum.threads` | OPEN | Complete and review table-level DDL record before migration approval |
| `forum.replies` | OPEN | Complete and review table-level DDL record before migration approval |
| `forum.tags` | OPEN | Complete and review table-level DDL record before migration approval |
| `forum.thread_tags` | OPEN | Complete and review table-level DDL record before migration approval |
| `forum.thread_votes` | OPEN | Complete and review table-level DDL record before migration approval |
| `forum.reply_votes` | OPEN | Complete and review table-level DDL record before migration approval |
| `forum.reputation_events` | OPEN | Complete and review table-level DDL record before migration approval |
| `forum.moderation_reports` | OPEN | Complete and review table-level DDL record before migration approval |

### `commerce` — Commerce domain owner

| Table | Specification status | Next required action |
|---|---|---|
| `commerce.stores` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.products` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.product_variants` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.inventory_balances` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.inventory_reservations` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.inventory_movements` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.carts` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.cart_items` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.checkout_sessions` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.orders` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.order_items` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.payment_intents` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.payment_attempts` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.refunds` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.shipments` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.returns` | OPEN | Complete and review table-level DDL record before migration approval |
| `commerce.reviews` | OPEN | Complete and review table-level DDL record before migration approval |

### `jobs` — Jobs domain owner (includes gigs)

| Table | Specification status | Next required action |
|---|---|---|
| `jobs.companies` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.job_listings` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.resumes` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.applications` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.skills` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.job_skills` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.user_skills` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.interviews` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.application_events` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.gigs` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.contracts` | OPEN | Complete and review table-level DDL record before migration approval |
| `jobs.milestones` | OPEN | Complete and review table-level DDL record before migration approval |

### `stock_media` — Stock Media domain owner

| Table | Specification status | Next required action |
|---|---|---|
| `stock_media.contributor_profiles` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.assets` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.asset_versions` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.asset_files` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.licenses` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.collections` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.collection_assets` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.asset_purchases` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.download_grants` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.submissions` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.royalty_accruals` | OPEN | Complete and review table-level DDL record before migration approval |
| `stock_media.royalty_statements` | OPEN | Complete and review table-level DDL record before migration approval |

### `blog` — Blog domain owner

| Table | Specification status | Next required action |
|---|---|---|
| `blog.publications` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.publication_members` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.posts` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.post_versions` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.series` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.series_posts` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.topics` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.post_topics` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.comments` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.bookmarks` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.reactions` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.author_subscriptions` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.newsletter_issues` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.partner_applications` | OPEN | Complete and review table-level DDL record before migration approval |
| `blog.earning_snapshots` | OPEN | Complete and review table-level DDL record before migration approval |

### `wallet` — Finance / Wallet owner

| Table | Specification status | Next required action |
|---|---|---|
| `wallet.accounts` | OPEN | Complete and review table-level DDL record before migration approval |
| `wallet.ledger_transactions` | OPEN | Complete and review table-level DDL record before migration approval |
| `wallet.ledger_entries` | OPEN | Complete and review table-level DDL record before migration approval |
| `wallet.balance_projections` | OPEN | Complete and review table-level DDL record before migration approval |
| `wallet.payouts` | OPEN | Complete and review table-level DDL record before migration approval |
| `wallet.payout_items` | OPEN | Complete and review table-level DDL record before migration approval |
| `wallet.reconciliation_runs` | OPEN | Complete and review table-level DDL record before migration approval |
| `wallet.reconciliation_items` | OPEN | Complete and review table-level DDL record before migration approval |

### `billing` — Billing / Finance owner

| Table | Specification status | Next required action |
|---|---|---|
| `billing.plans` | OPEN | Complete and review table-level DDL record before migration approval |
| `billing.subscriptions` | OPEN | Complete and review table-level DDL record before migration approval |
| `billing.subscription_items` | OPEN | Complete and review table-level DDL record before migration approval |
| `billing.invoices` | OPEN | Complete and review table-level DDL record before migration approval |
| `billing.invoice_lines` | OPEN | Complete and review table-level DDL record before migration approval |
| `billing.entitlement_grants` | OPEN | Complete and review table-level DDL record before migration approval |
| `billing.fee_rules` | OPEN | Complete and review table-level DDL record before migration approval |
| `billing.tax_profiles` | OPEN | Complete and review table-level DDL record before migration approval |

### `ads` — Ads domain owner; release-gated

| Table | Specification status | Next required action |
|---|---|---|
| `ads.advertisers` | OPEN | Complete and review table-level DDL record before migration approval |
| `ads.campaigns` | OPEN | Complete and review table-level DDL record before migration approval |
| `ads.ad_sets` | OPEN | Complete and review table-level DDL record before migration approval |
| `ads.ads` | OPEN | Complete and review table-level DDL record before migration approval |
| `ads.ad_reviews` | OPEN | Complete and review table-level DDL record before migration approval |
| `ads.placement_rules` | OPEN | Complete and review table-level DDL record before migration approval |
| `ads.budget_reservations` | OPEN | Complete and review table-level DDL record before migration approval |

### `growth` — OWNER DECISION REQUIRED — Section 37.2 does not name Growth

| Table | Specification status | Next required action |
|---|---|---|
| `growth.referral_codes` | OPEN | Complete and review table-level DDL record before migration approval |
| `growth.referrals` | OPEN | Complete and review table-level DDL record before migration approval |
| `growth.affiliate_accounts` | OPEN | Complete and review table-level DDL record before migration approval |
| `growth.affiliate_commissions` | OPEN | Complete and review table-level DDL record before migration approval |

### `support` — Support domain owner

| Table | Specification status | Next required action |
|---|---|---|
| `support.tickets` | OPEN | Complete and review table-level DDL record before migration approval |
| `support.ticket_messages` | OPEN | Complete and review table-level DDL record before migration approval |
| `support.ticket_events` | OPEN | Complete and review table-level DDL record before migration approval |

### `trust_safety` — Trust & Safety domain owner

| Table | Specification status | Next required action |
|---|---|---|
| `trust_safety.reports` | OPEN | Complete and review table-level DDL record before migration approval |
| `trust_safety.moderation_cases` | OPEN | Complete and review table-level DDL record before migration approval |
| `trust_safety.case_events` | OPEN | Complete and review table-level DDL record before migration approval |
| `trust_safety.appeals` | OPEN | Complete and review table-level DDL record before migration approval |

### `platform` — Platform Kernel owner

| Table | Specification status | Next required action |
|---|---|---|
| `platform.media_assets` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.notifications` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.notification_preferences` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.outbox_events` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.inbox_dedup` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.idempotency_keys` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.audit_logs` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.feature_flags` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.module_registry` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.config_entries` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.shard_directory` | OPEN | Complete and review table-level DDL record before migration approval |
| `platform.webhook_inbox` | OPEN | Complete and review table-level DDL record before migration approval |

## 5. Source rules that apply across tables

1. IDs are UUID; UUIDv7 may be used for distributed business IDs, but it is not automatically a shard key and must not encode PII.
2. Store timestamps in UTC using `TIMESTAMPTZ`.
3. Money uses `amount_minor BIGINT` and `currency_code CHAR(3)`; never floating point. Commission/percentage uses integer basis points; FX uses `NUMERIC`.
4. Use `TEXT` plus CHECK/lookup and versioned migrations for status; do not introduce mutable PostgreSQL ENUMs without an approved decision.
5. Use JSONB only for bounded flexible metadata that is not commonly filtered, joined or sorted.
6. FKs are limited to same module-owned schema and same shard. Cross-schema/module/shard references use owner-defined IDs and API/event contracts.
7. Application pre-checks do not replace database uniqueness/constraint enforcement.
8. Financial ledger, audit and append-only history are not edited or soft-deleted to correct mistakes. Use compensating/reversal records as specified.
9. Credentials/tokens must be hashed, encrypted or tokenized; never store raw secrets, card PAN/CVV or raw bank credentials in PostgreSQL.
10. Projections (feed, counters, search, analytics, leaderboard, balance cache) are rebuildable and are not financial authority.

## 6. Migration sequencing and operational controls

Follow the source order:

1. Required schemas, roles, grants and migration ledger only; no optional extension without approval.
2. Identity principal/profile/email/device and private-data boundary.
3. Organization membership, permission catalog and role assignments.
4. Platform idempotency/outbox/inbox/audit/notification foundation.
5. Only in-scope domain schemas in approved roadmap order.
6. Wallet accounts/ledger posting controls, billing and Finance constraints before any money flow.
7. Indexes/partitions only from query and retention evidence.
8. Backfills with checkpoints, validation/reconciliation, then cutover.

Use expand → backfill → validate → switch → later contract. Production recovery is application rollback/forward-fix, not destructive down-migration. Use versioned Prisma Migrate only, review generated SQL, rehearse in staging and require production approval.

## 7. Known decisions and blockers

| ID | Issue | Current state | Required closure |
|---|---|---|---|
| DEC-006 | Growth schema ownership | OPEN | Product + Finance + Engineering approve whether Growth is a separate bounded context and its settlement boundary |
| TECH-001 | Per-table migration-ready specification | OPEN | Complete this register and each detailed table record; reviewed SQL and migration tests later |
| TECH-002 | Field/constraint source parity | PARTIAL | Exhaustive table-by-table comparison against source Sections 16.5–16.11; resolve every mismatch |
| GATE-002 | Wallet deposits/payouts/escrow/refunds/chargebacks | BLOCKED pending approvals | Finance, qualified legal, provider, KYC/AML/tax, settlement and reconciliation approval |
| GATE-004 | Ads billing/targeting | GATED | Product, privacy, legal and Finance approval |
| Data governance | Exact retention, deletion and legal-hold periods | OPEN | Privacy/Legal and domain owner define values per data class and market |
| Physical design | Indexes, partitions, shard counts and SLOs | EVIDENCE REQUIRED | Actual query plans, workload/load tests and approved operational targets |

## 8. Exit criteria

A table can move from OPEN to IN REVIEW only when its full record is complete and generated SQL is submitted. It can move to APPROVED only after required reviewers approve and evidence is linked. A table can be DEFERRED only when the product/phase scope explicitly excludes it; deferred tables must not be created pre-emptively.

**Current conclusion:** The source-aligned logical inventory is organized, but the database is not yet migration-ready as a whole. This register is a traceability and completion tool, not DDL, implementation, legal approval or production evidence.
