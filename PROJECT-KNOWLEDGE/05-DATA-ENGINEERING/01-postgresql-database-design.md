# 16. PostgreSQL Database Design

## 16.1 Design goal and limits

This is the platform's logical source-of-truth schema and scale path. It is not a promise that one PostgreSQL server can handle billions of concurrent requests. Approved application SLO/load targets in Section 20 are TBD; figures in earlier drafts are hypotheses, not measured capacity or contractual guarantees.

Product/SRE must document user journeys, region, test profile, owner, evidence and approval. Registered/active users, peak/average RPS, read/write mix, burst/hot-key distribution, storage growth, region, retention, RPO/RTO and p99 targets remain unspecified. Therefore, do not invent node/shard counts or capacity guarantees.

Start with module-owned schemas in an HA PostgreSQL cluster. As load grows, separate bounded-context databases, then logical shards. Make query paths and ownership shard-ready, but do not introduce service/database fan-out before evidence supports it.

## 16.2 Data-store responsibilities

- **PostgreSQL:** identity, products, orders, wallet ledger, subscriptions, workflow state and other transactional sources of truth.
- **Redis/Valkey:** not in Phases 0/1. Add managed Memorystore only when measured read pressure, rate-limit, feed-projection or leaderboard needs justify it. Cache loss must be recoverable from PostgreSQL.
- **GCP Pub/Sub:** introduce with the transactional outbox when the first decoupled asynchronous event use case exists. Assume at-least-once delivery; consumers must deduplicate and be idempotent. A broker is not mandatory in Phase 0.
- **Search:** PostgreSQL full-text search in v1. Add a rebuildable OpenSearch projection only if relevance/filtering/volume SLOs are not met; PostgreSQL remains canonical.
- **ClickHouse:** not in Phases 0/1. Consider only if high-volume impression/click/reading analytics harms PostgreSQL SLOs; review retention, privacy and cost first.
- **Google Cloud Storage:** encrypted media/document objects in private buckets with signed upload/download URLs. PostgreSQL stores metadata, object key, checksum and access state. KYC object access/retention has a separate policy.
- **Temporal:** begin with PostgreSQL state machines and outbox. Evaluate a durable workflow engine only if long-running retryable payment/payout/moderation/media workflows become complex. It is not a ledger replacement.

## 16.3 Common column, ID and type rules

- ID = UUID; TS = TIMESTAMPTZ. Mutable entities use created_at and updated_at; append-only tables use occurred_at/created_at. deleted_at is only for recoverable user content, not ledger/audit/event records. Use version INT for optimistic updates where needed.
- UUIDv7 may be used for distributed business IDs, but never encode PII/meaningful data in IDs. UUIDv7 is not automatically a shard key. Monotonic leading keys can create hot ranges; choose distribution key first and benchmark.
- User-owned rows use owner_user_id; organization/store-owned rows use tenant_id/organization_id/store_id. Tables queried together should be co-located using the same shard key.
- Store time in UTC with TIMESTAMPTZ. Money uses amount_minor BIGINT + currency_code CHAR(3), never floating point. Percentages/commissions use integer basis points (fee_bps); FX rates use NUMERIC.
- Normalize core relation columns. JSONB is for bounded flexible metadata not commonly filtered/joined/sorted.
- Use TEXT + CHECK/lookup table and versioned migrations for status; avoid mutable PostgreSQL ENUMs that block releases.
- Foreign keys only inside the same module-owned schema and same shard. No cross-schema/module/shard FK, even inside one PostgreSQL cluster. Use public API/event/reference IDs. Put sensitive fields in private_data with separate roles/grants.
- Credentials/tokens are stored as hashes, encrypted values or tokenized references—not raw secrets. Never store card PAN/CVV or raw bank credentials in PostgreSQL.

## 16.4 Schema ownership catalog

| Schema / owner | Canonical entities |
|---|---|
| identity | users, profiles, user_emails, auth_identities, organizations, roles, permissions, preferences, devices |
| private_data | KYC cases and documents |
| social | posts, comments, reactions, follow edges, friendships, stories, groups, conversations, messages |
| quiz | quizzes, versions, questions, options, attempts, answers, badges, leaderboard projection |
| forum | categories, threads, replies, votes, tags, reputation events, reports |
| commerce | stores, products, variants, inventory balances/reservations, carts, checkout, orders, payment intents, shipments, returns, reviews |
| jobs | companies, job listings, applications, resumes, skills, interviews, gigs, contracts, milestones |
| stock_media | assets/versions/files, licenses, purchases, download grants, submissions, collections, royalty accruals |
| blog | publications, posts/versions, series, topics, comments, reactions, bookmarks, subscriptions, newsletter issues, earning snapshots |
| wallet | accounts, ledger transactions, ledger entries, balance projections, payouts |
| billing | plans, subscriptions, invoices/lines, entitlement grants, fee rules, tax profiles |
| ads | advertisers, campaigns, ad sets, ads, reviews, budget reservations |
| growth | referral codes, referrals, affiliate accounts, affiliate commissions |
| support | tickets, ticket messages, ticket events |
| trust_safety | reports, moderation cases, case events, appeals |
| platform | media assets, notifications, audit logs, outbox events, inbox dedup, idempotency keys, feature flags, module registry, config entries, shard directory |
| tools | No default shared tools schema; persistent state belongs to its owning module or an explicitly named schema |

## 16.5 Critical invariants

- **identity.users:** unique username_key; shard by user_id. Global username uniqueness needs an identity-directory coordination mechanism after sharding.
- **identity.user_emails:** normalized email is globally unique; application-only pre-check is not race-safe.
- **social.posts:** author/time partial index; feed is a projection. High-follower authors may need pull/merge.
- **social.follow_edges:** canonical edge; reverse follower-list projection is idempotently rebuilt from events.
- **social.messages:** route by conversation_id; time-bucket large message history and use cursor pagination.
- **commerce.orders:** one order per store in multi-store checkout; separate buyer/store history indexes.
- **commerce.inventory_balances:** conditional atomic reservation and idempotent reservation row prevent oversell; quantities cannot be negative.
- **commerce.payment_intents:** unique provider + idempotency key; provider calls occur outside DB transactions; no PAN/CVV.
- **wallet.ledger_transactions:** unique idempotency scope/key; posted transactions are immutable and corrected by reversal.
- **wallet.ledger_entries:** append-only double entry; debit equals credit per transaction/currency before posting; amount > 0.
- **wallet.balance_projections:** derived/rebuildable only; reconcile against ledger.
- **platform.outbox_events:** business row and outbox row commit in one transaction; at-least-once relay plus consumer inbox dedupe.
- **platform.notifications:** recipient/time keyset reads and unread index; retention/partitioning only when volume justifies it.
- **platform.audit_logs:** append-only, time-partitioned; exclude secrets and unnecessary PII.
- **platform.idempotency_keys:** same key with a different request hash is rejected; TTL/cleanup is explicit and auditable.
- **billing.subscriptions:** exactly one owner (user or organization); index by owner/status/period.

## 16.6 Identity and private data

Google Cloud Identity Platform manages credentials/password/MFA/refresh sessions. The app database does not store password hashes, MFA secrets or refresh tokens. auth_identities stores only internal user_id ↔ provider subject mapping. Do not build a separate refresh-token/session table. Use Identity Platform controls to revoke provider sessions; retain token-free security/session audit events if needed.

KYC cases/documents belong in private_data with separate database roles/field encryption and audited staff reads. Store encrypted object references, not document bytes in relational rows.

## 16.7 Scale, partitioning and operations

- Partition only high-volume time-series tables when measured size/query/retention needs justify it.
- Use PgBouncer and bounded connection pools; monitor pool wait, replica lag, lock wait, WAL/checkpoint, autovacuum, bloat, dead tuples, disk growth, outbox lag and shard skew.
- Backups: encrypted base backup + WAL/PITR; cross-region copy only where legally allowed; define RPO/RTO and run restore drills.
- Use versioned Prisma Migrate only. Review generated SQL; rehearse in staging and require production approval. Migration pattern: expand → backfill → dual-read/validate → cutover → contract. Large backfills are batched/checkpointed/rate-limited.
- Use CREATE INDEX CONCURRENTLY outside transaction blocks for online index creation; define maintenance window and rollback plan.
- Phase 0/1: one HA PostgreSQL primary + standby/read replica, module schema ownership, PgBouncer, backup/PITR, constraints, query dashboards, migrations and outbox.
- Phase 2: separate database/replica pools for bounded contexts with independent QPS/retention/availability.
- Phase 3: logical shards only for proven write/storage bottlenecks, with routing directory, placement, hot-shard isolation and online movement drills.
- Phase 4: consider Scylla/Cassandra, distributed SQL, graph or warehouse only for matching measured workloads.

## 16.8 Patterns referenced by the source

The source cites Instagram's logical-to-physical PostgreSQL sharding, Meta TAO's typed object/association API for read-heavy social graphs, Discord's channel + time-bucket message storage, Citus tenant distribution/co-location, Google Spanner hotspot guidance, and Stripe idempotent requests. These are reference patterns, not instructions to copy another company's architecture wholesale.



## 16.9 Query and index design

Indexes must follow measured query patterns; do not add an index blindly for every filter or sort column. For composite B-tree indexes, put equality columns first, followed by range/order columns. A partial index helps only when the query predicate matches its predicate. Do not lead with a low-cardinality status column by itself. Add GIN/JSONB, trigram or covering indexes only for measured queries; every index adds disk, write and vacuum cost.

- Enforce unique business rules with database constraints; an application pre-check alone is not race-safe.
- Avoid deep OFFSET pagination. Use cursor/keyset pagination, for example (created_at, id) < (:cursor_time, :cursor_id) with matching descending order.
- Avoid SELECT *, N+1 queries and unbounded joins; read only the columns needed by the response.
- Use EXPLAIN (ANALYZE, BUFFERS) and pg_stat_statements with representative data/traffic. Compare before/after query plans and latency after index changes.
- Route stale-tolerant reads to a PostgreSQL read replica only where acceptable; monitor replica lag. Read-after-write requests go to the primary.
- Feed reads must not perform an unbounded follow-graph × posts join. Use a rebuildable feed-reference projection; fan out for normal authors and pull/merge for very high-follower authors after a measured threshold. Feed entries hold references (post_id/author_id/time/score), not full post copies.
- Counters, leaderboards and search indexes are rebuildable projections. Hot counters may need write sharding or periodic aggregation after measurement.

Representative query-driven index patterns from the source:

| Access pattern | Index / guardrail |
|---|---|
| Normalized email lookup | Unique normalized email; global uniqueness after sharding needs identity-directory coordination. |
| Latest public posts by author | Partial index on author_id, published_at DESC, id DESC for published, non-deleted posts. |
| Followers of a user | Reverse follower projection keyed by followee_id/follower_id; rebuild idempotently from canonical follow edges. |
| Accounts followed by a user | Canonical follower_id/followee_id edge key. |
| Recent conversation messages | conversation_id + bucket/time + message ID; keyset cursor and partition pruning. |
| Buyer/store order history | Separate buyer_id and store_id indexes with created_at/id cursor order. |
| Ledger history | account_id + created_at/entry_id; ledger immutable, projection reconciled. |
| Outbox relay | Partial index for unpublished events; at-least-once relay + inbox dedupe. |
| Unread notifications | recipient_id + created_at/id partial index where read_at is null; include partition key where required. |

## 16.10 Partitioning and horizontal sharding

Partitioning and sharding are different:

- **Partitioning** splits a large logical table into child tables inside the same PostgreSQL cluster. It does not add database nodes or by itself increase horizontal write capacity.
- Partition only genuinely large append/retention tables when measured size, query and retention needs justify it (examples: audit logs, outbox events, notifications or short-retention event logs). Do not partition every table.
- For time-range partitions, use the relevant event/creation timestamp; create future partitions ahead of time and monitor pruning. Retention-based DROP/DETACH requires an approved retention policy.
- Partitioned table primary/unique constraints must include the partition key. A globally generated event ID alone is not a global unique DB constraint on a partitioned table; design its lookup route accordingly.
- Do not create a securities-market candles schema merely because the platform has Stock Media or product inventory. The source does not define a financial market-data feature, instruments, exchanges, timeframes or retention requirements. Such a schema requires a separately approved product requirement.

**Horizontal sharding** routes rows/traffic across independent PostgreSQL clusters/nodes:
- Choose a high-cardinality, reasonably even distribution key that matches ownership/access paths: user-owned data → user_id; organization/store data → organization_id/store_id; chat → conversation_id. Co-locate related tables and include the shard key in filters/joins.
- Do not use status, country or timestamp alone as the distribution key.
- Keep stable logical shard IDs and map them through platform.shard_directory; never hard-code physical-host modulo in application code.
- Isolate a hot user/tenant/conversation when evidence requires it.
- Online movement requires backfill/checkpoint → replication catch-up → shadow read/reconciliation → controlled route switch → rollback window. Do not drop the old copy before successful validation.
- If Citus is selected later, co-located tenant tables must use the same tenant filter in queries.

## 16.11 Transaction, retry and consistency boundaries

- Identity uniqueness, order state, inventory reservation and wallet/payment posting require primary/ACID transaction semantics. Read-after-write reads go to the primary.
- Feed, counters, search, analytics, notification delivery and recommendations are eventual/read projections; define whether replica/cache lag is acceptable for each user journey.
- Assume HTTP requests, Pub/Sub messages (when used) and provider callbacks can be retried. Order/payment/payout/credit posting needs a unique scope + idempotency_key; reject the same key with a different request hash.
- Commit the business row and outbox event in the same PostgreSQL transaction. The relay is at-least-once; consumers use inbox deduplication and idempotent handlers.
- Do not call external network/provider APIs inside an open DB transaction.
- Keep transactions local to one module/shard. For multi-store checkout, payment, payout and cross-module flows, use PostgreSQL state machines + outbox + idempotency + compensation + reconciliation first.
- Add Temporal/Saga only if long-running retryable workflows become demonstrably complex. Do not use distributed two-phase commit or synchronous joins across all modules.
- Wallet ledger is append-only double-entry. Reconcile balance projections against the ledger continuously or on an approved schedule; coordinate order/inventory state through explicit workflows.

## 16.12 Connection, database security, backup and migration operations

- Do not allocate one database connection per user. Use bounded application pools plus PgBouncer/managed pooling; total pool budget, including replicas, must stay below PostgreSQL max_connections, with emergency administrative capacity reserved.
- If transaction pooling is used, test compatibility for session state, SET, LISTEN, session advisory locks, temporary tables and prepared statements. A pool-mode change requires application integration tests.
- Use separate least-privilege database roles/credentials for modules/apps, migrations, workers and operators. Enforce private networking, TLS in transit, provider-equivalent encryption at rest/backups, Secret Manager, tighter grants for PII schemas and tenant scoping in every query.
- PostgreSQL Row-Level Security may be defense in depth, but it must not be the only security boundary without integration tests proving transaction-scoped tenant context works correctly with the chosen pooler.
- Consent, export/delete, retention and legal-hold workflows are separate. A deletion request must respect legal/financial retention; do not edit immutable ledger/audit rows. Where legally approved, redact/anonymize PII without corrupting accounting evidence.
- Keep secrets and unnecessary PII out of audit payloads. Determine data residency from approved home_region/organization policy.
- Backups use encrypted base backup + WAL/PITR; cross-region copies only where legally permitted. Define service-specific RPO/RTO and run restore drills.
- Use versioned Prisma Migrate only. Review generated SQL, rehearse in staging and obtain production approval. Migration sequence: expand → backfill → dual-read/validate → cutover → contract. Large backfills are batched, checkpointed and rate-limited; avoid long locks.
- Use CREATE INDEX CONCURRENTLY outside transaction blocks for online index creation, with a maintenance window and rollback plan.
- Monitor autovacuum, bloat, WAL/checkpoint, replica lag, lock wait, connection-pool wait, dead tuples, disk growth, per-shard skew and outbox lag.

## 16.13 Database evolution sequence

- **Phase 0/1:** One HA PostgreSQL primary + standby/read replica, module-owned schemas, PgBouncer, backup/PITR, constraints, query dashboards, migrations and outbox. Measure peak read/write QPS, p95/p99, hot-key/celebrity-tenant behavior, failover, replica lag and storage/index growth with production-like tests before setting capacity budgets.
- **Phase 2:** Separate DB/replica pools only for bounded contexts with independently measured QPS, retention or availability needs. Define API/event contracts, data owner, migrations and reconciliation first.
- **Phase 3:** Introduce logical shards only for proven write/storage bottlenecks, with routing directory, placement, hot-shard isolation and online-movement drills.
- **Phase 4:** Consider Scylla/Cassandra, distributed SQL, graph databases or a warehouse only for workloads that demonstrably match those systems. Do not replace the transactional PostgreSQL core without a specific ADR.

## References recorded in the source

- PostgreSQL 18 partitioning: https://www.postgresql.org/docs/18/ddl-partitioning.html
- PostgreSQL multicolumn and partial indexes: https://www.postgresql.org/docs/18/indexes-multicolumn.html and https://www.postgresql.org/docs/18/indexes-partial.html
- PgBouncer: https://www.pgbouncer.org/features.html
- Google Spanner schema design: https://cloud.google.com/spanner/docs/schema-design
- Citus data modeling: https://docs.citusdata.com/en/stable/sharding/data_modeling.html
- Instagram Engineering: https://instagram-engineering.com/sharding-ids-at-instagram-1cf5a71e5a5c
- Meta TAO: https://engineering.fb.com/2013/06/25/core-infra/tao-the-power-of-the-graph/
- Discord message storage: https://discord.com/blog/how-discord-stores-trillions-of-messages
- Stripe idempotent requests: https://docs.stripe.com/api/idempotent_requests


## 16.14 Canonical table catalog

The source-aligned table-by-table field catalog is maintained in [`03-canonical-table-catalog.md`](./03-canonical-table-catalog.md). It covers the logical tables and source-stated fields/constraints in Documentation v4.0 Sections 16.5–16.11, plus the webhook and reconciliation records required by Section 37.2. It is not executable DDL. Do not treat a listed table as migration-ready until all Section 37.2 requirements (types, nullability, defaults, constraints, indexes, owner, retention/data class and query pattern) are reviewed and approved.


## 16.15 Source subsection mapping and parity boundary

The uploaded source numbers the database subsections 16.1–16.15. This Markdown document groups several related topics, so its local subsection numbers after 16.7 do not mirror every source subsection number one-to-one. The canonical field catalog is the authoritative transcription destination for source Sections 16.5–16.11.

| Uploaded source subsection | Markdown destination |
|---|---|
| 16.1–16.4 | 16.1–16.4 above |
| 16.5–16.11 | [Canonical Table Catalog](./03-canonical-table-catalog.md) and 16.5–16.7 above |
| 16.12 Index and query performance | 16.9 Query and index design |
| 16.13 Partitioning and horizontal sharding | 16.10 Partitioning and horizontal sharding |
| 16.14 Transaction, retry and consistency boundary | 16.11 Transaction, retry and consistency boundaries |
| 16.15 Connection, security, backup and operations | 16.12 Connection, database security, backup and migration operations |
| 37.2 ERD, schema ownership, migration and seed order | [Table-Level Schema Specification Register](./06-table-level-schema-specification-register.md), [Canonical Table Catalog](./03-canonical-table-catalog.md), and [Schema Migration Readiness](./04-schema-migration-readiness.md) |

Source parity is reviewed against the uploaded PDF. This does not make any of the 152 logical records migration-ready: nullability/defaults, complete keys and constraints, exact indexes, owner approval, retention/data class, query evidence, generated SQL and migration tests remain open wherever not explicitly specified and approved.
