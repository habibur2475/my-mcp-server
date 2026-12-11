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
