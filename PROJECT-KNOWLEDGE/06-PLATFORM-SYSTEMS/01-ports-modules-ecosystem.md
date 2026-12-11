# 24–26. Ports & Adapters, Module Lifecycle and Ecosystem

## 24. Ports & Adapters — Replaceable Integrations

Business logic must not be directly coupled to storage, search, queue or payment-provider SDKs. Put only integrations actually used behind Ports/Adapters. Do not build unused provider adapters or premature multi-cloud abstractions in the MVP. Switch providers through configuration and an ADR.

Initial package shape:

```text
packages/ports/       # SearchPort, StoragePort, QueuePort, PaymentPort, EmailPort
packages/adapters/
  search-postgres/    # OpenSearch only later if search SLO fails
  storage-gcs/        # selected GCP object-storage adapter
  payment-provider/   # one launch-market-verified provider only
  queue-pubsub/       # add only when asynchronous events are used
```

Example configuration: SEARCH_PROVIDER=postgres_fts and STORAGE_PROVIDER=gcs. QUEUE_PROVIDER=pubsub only when the queue is used.

Rules:
1. Each Port has a contract-test suite. A new adapter cannot merge until all contract tests pass.
2. Vendor types/IDs must not leak into the domain model; use the platform's own externalId field.
3. PostgreSQL is the source of truth. Search, cache and analytics are rebuildable projections that can be recreated from outbox/events.
4. Managed services (Cloud SQL, GCS, Pub/Sub, Identity Platform) are acceptable parts of the selected GCP deployment; document security, cost, backup and exit/adapter plans.

| Capability | Default | Alternatives / switch condition |
|---|---|---|
| Search | PostgreSQL full-text v1 | OpenSearch/Elasticsearch/Meilisearch only if PostgreSQL search SLO fails; create new index, replay outbox, shadow-compare, then switch alias |
| Object storage | Google Cloud Storage | S3/R2/MinIO only if portability requirement justifies it; sync, dual-read, write flip, retire old bucket |
| Cloud/server | GKE Standard regional, Delhi/asia-south2 target | AWS EKS/Azure AKS/self-managed Kubernetes; portable images/IaC and staged gateway/DNS migration |
| Database | GCP Cloud SQL PostgreSQL | Other provider/self-hosted only after logical replication, read-only cutover and promotion plan |
| Queue | GCP Pub/Sub when needed | NATS/Kafka/SQS only if Pub/Sub or portability requirements fail; dual-publish, migrate consumers, retire old |
| Payment | PaymentPort; provider TBD | Market-eligible provider after legal and payout checks; route by country/currency through config, not code |
| Email/SMS | One tested provider per channel | Second provider only if delivery SLO and economics justify fallback |
| Flags/Auth/Analytics | Identity Platform for Auth; simple DB/config flags; analytics deferred | OIDC-compatible IdP/OpenFeature/analytics provider only when justified |

## 25. Module Lifecycle — Add or Remove Modules

Each module registers with the Platform Kernel through a Module Manifest. The source example includes id, version, navigation label/icon/route/order, bottomNav, permissions, entitlements, published/consumed events, search indexes, feature flag and settings schema.

Adding a module:
1. Run pnpm gen:module <name> to generate backend, frontend, schema and manifest template.
2. Create its own DB schema and migration; do not query another module's tables directly.
3. Use Kernel services: Identity, Wallet/Entitlement, Notification, Search and Media.
4. Register the manifest; Navigation, Permission, Search and Admin Menu are generated from it.
5. Release behind a feature flag: Beta → GA.

Removing/disabling a module:
Feature flag OFF (hide UI/API) → stop event publish/consume → export/archive data → apply approved retention period (90 days is only an example) → drop schema. Other modules remain independent because they depend only on events/public APIs.

Safeguards:
- Dependency-boundary lint (Nx/dependency-cruiser): modules depend only on Kernel/shared contracts.
- Event Schema Registry using CloudEvents + JSON Schema/Protobuf; changes are backward-compatible.
- DB migration follows Expand → Migrate → Contract for zero downtime.
- API versioning and deprecation policy; source proposes at least six months.

## 26. Ecosystem Design — Modules Work Together

Shared capabilities are implemented once: One Account, Profile, Wallet, Subscription/Entitlement, Notification Inbox, Search, Reputation/XP and Creator Hub.

| Cross-module flow | Outcome |
|---|---|
| Quiz passed → Certificate | Verified Skill badge on Jobs Resume |
| Forum Best Answer → Reputation | Trust Level rises; faster Seller/Contributor review |
| Contributor Asset → Social Share | Asset card and download link in a post |
| Shop Product → Social/Forum mention | Product card embed and affiliate attribution |
| Jobs Gig → Stock/Tools | Freelancer uses licensed assets and tools for delivery |
| Tools Output → Stock Upload | Tool-created file can be uploaded to Contributor workflow |
| Wallet Earnings (Shop/Stock/Gig/Quiz Prize) | One balance and one withdrawal flow |
| Forum thread → Blog article | Expand a popular answer into an article with two-way links |
| Blog article → Shop/Stock embed | Product/asset cards; affiliate revenue can be shared with the writer |

Creator Hub shows content creators (Quiz Creators, Sellers, Contributors, Forum Experts, Freelancers) their earnings, performance and payouts in one dashboard.

Unified Graph models user ↔ content ↔ entity relationships for cross-module recommendations and search.

Platform XP/Streak rewards activity across modules. Level-based perks may include fee discounts and badges.
