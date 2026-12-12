# Domain Boundaries and Data Ownership

**Status:** Source-reconciled proposal; product-owner approval still required for the explicitly marked decisions.  
**Source basis:** Documentation v4.0.docx / internal PROJECT_CONTEXT.md v4.2, Sections 1, 4–5, 16.4, 16.6 and 37.2.  
**Scope:** Product-module count, Messenger placement, logical domain ownership and the `growth` schema.

## 1. Why this document exists

The source uses inconsistent wording for module count and Messenger placement:

- Section 1 describes “eight modules” but enumerates Social, Messenger, Quiz, Forum, E-Commerce, Jobs, Stock Media, Blog and Tools.
- Section 4's module list and Section 5's application/API folder trees enumerate eight domain modules: Social, Quiz, Forum, Commerce, Jobs, Stock Media, Blog and Tools. Messenger is not a ninth folder/module.
- Section 16.4's schema-navigation matrix and Section 16.6 place conversations and messages under the Social data domain.
- Section 37.2's ownership statement explicitly assigns “social = posts/graph/chat”.

The purpose is to preserve the source's feature scope without creating a ninth bounded context or a separate Messenger service that the source architecture does not define.

## 2. Proposed canonical module model

<badge>PROPOSED — OWNER APPROVAL REQUIRED</badge>

Treat the platform as **eight product domain modules**, with Messenger as a major capability within Social rather than a separate top-level module.

| Canonical module | Scope | Source-aligned ownership boundary |
|---|---|---|
| Social | Profiles' social surfaces, posts, feed, relationships, groups, pages, events, stories, reactions, comments and creator/social publishing capabilities | Owns social graph/content and the source-defined chat/conversation domain |
| Quiz | Quiz authoring, versions, questions, attempts, answers, results and approved assessment capabilities | Owns quiz definitions and attempt/answer records |
| Forum | Categories, threads, replies, votes, tags, reputation events and forum moderation context | Owns forum discussion and reputation source records |
| Commerce | Stores, products, variants, inventory, carts, checkout, orders, payment intents, shipments, returns and reviews | Owns commerce transaction and order lifecycle |
| Jobs | Companies, jobs, applications, contracts and gig marketplace workflows | Owns job/gig business records; gig is not a separate Freelancing module |
| Stock Media | Assets, versions/files metadata, licenses, purchases, download grants, submissions, collections and royalty accruals | Owns stock asset catalog and licensing records |
| Blog | Publications, posts/versions, series, topics, comments, reactions, bookmarks, subscriptions, newsletters and earning snapshots | Owns publishing and reading/earning snapshot records; wallet remains financial authority |
| Tools | Tool capabilities and any explicitly approved persistent state | No catch-all schema by default; persistent state must have an explicitly named owner |

### 2.1 Messenger capability within Social

Messenger remains a first-class user-facing capability and retains its source Page Catalog entries and routes, including Inbox, Chat, New Chat/Group Chat, Chat Settings and Call Screen.

For the current source-aligned baseline:

- Messenger UI routes remain under the shared application shell as currently catalogued.
- Conversation, membership and message records remain owned by the Social domain.
- The Social domain enforces conversation membership, message visibility, block/report policy and message lifecycle.
- Notifications are delivered through the shared Platform notification capability; notification delivery does not become the owner of message content.
- Media bytes are owned by the shared media/storage capability; Social stores references and access context, not duplicate binary files.
- Search may build a projection only under the source visibility/privacy rules; it does not own canonical message records.
- Real-time transport (WebSocket/SSE), presence, calls, voice/video processing and any separate worker/runtime are implementation choices requiring their own feature trigger, threat/privacy review, measurable SLO and ADR. This document does not approve a separate messaging microservice.

**Important:** This is a bounded-context proposal derived from the source's folder tree and explicit schema ownership. Product owner approval is still required before treating the module-count ambiguity as formally closed.

## 3. Shared Platform Kernel capabilities

These are shared capabilities, not additional product modules merely because they have their own package, table schema or runtime responsibility:

- Identity and account lifecycle
- Access control and permission evaluation
- Entitlements and subscription state
- Wallet/billing integration boundary (the Wallet ledger remains its own financial domain/owner)
- Notifications and delivery orchestration
- Media metadata/storage access boundary
- Search projections and query orchestration
- Eventing, outbox/inbox and idempotency
- Module registry/configuration and feature flags
- Audit, observability and operational controls

A shared capability may have a clear data owner and internal module boundary. It must not become a general-purpose shared database that every product module writes directly.

## 4. Canonical data ownership proposal

The following ownership map consolidates the source's Section 16.4 schema matrix and Section 37.2 ownership list. It does not authorize cross-schema foreign keys or direct cross-module table writes.

| Schema / data area | Proposed owner | Canonical responsibility | Boundary |
|---|---|---|---|
| `identity` | Identity | Users, profiles, auth mapping, devices, preferences, organizations, memberships, roles, permissions and role assignments | Credential authority remains the selected identity provider; application identity/authorization records remain platform-owned |
| `private_data` | Security/Privacy-controlled platform capability | KYC cases/documents and restricted PII | Separate grants/encryption/retention; staff access audited |
| `social` | Social | Posts, graph, groups/pages, conversations, members and messages | Includes Messenger data ownership under this proposal |
| `quiz` | Quiz | Quizzes, versions, questions, options, attempts, answers and badges | No independent wallet balance or payout authority |
| `forum` | Forum | Categories, threads, replies, votes, tags, reputation events and reports | Reputation projections may be shared; source records stay owned |
| `commerce` | Commerce | Catalog, cart, checkout, orders, inventory, payment intents, refunds, shipments and reviews | Provider payment credentials stay outside the application database |
| `jobs` | Jobs | Companies, jobs, applications, contracts and gig records | Buyer/customer context is order-side; Freelancer is a scoped capability, not a global role by default |
| `stock_media` | Stock Media | Assets, versions, files metadata, licenses, purchases, grants, submissions, collections and royalty accruals | Binary objects live in object storage; catalog/rights metadata stays in PostgreSQL |
| `blog` | Blog | Publications, posts/versions, series, topics, comments, reactions, bookmarks, subscriptions, newsletter issues and earning snapshots | Earning snapshots are not the financial ledger |
| `wallet` | Finance/Wallet | Accounts, ledger transactions/entries, balance projections, payouts and reconciliation | Immutable double-entry ledger is the only monetary source of truth |
| `billing` | Billing/Finance | Plans, subscriptions, invoices/lines, entitlement grants, fee rules and tax profiles | Effective-dated rules; invoice snapshots retained |
| `ads` | Ads | Advertisers, campaigns, ad sets, ads/reviews, placements and budget reservations | Paid/personalized delivery remains gated by legal/privacy/Finance approval |
| `support` | Support | Tickets, ticket messages and ticket events | Staff visibility and retention enforced |
| `trust_safety` | Trust & Safety | Reports, moderation cases, case events and appeals | Append-only case history and audited decisions |
| `platform` | Platform Kernel | Outbox/inbox, idempotency, audit, notifications, media metadata, feature flags, module registry, config and shard directory | Shared operational records; domain content stays with domain owner |
| `growth` | Growth capability — proposed owner | Referral codes, referrals, affiliate accounts and affiliate commissions | Growth calculates/records attribution; payable settlement is posted only through Wallet |

### 4.1 Growth schema ownership — explicit proposal

The source table catalog defines `growth.referral_codes`, `growth.referrals`, `growth.affiliate_accounts` and `growth.affiliate_commissions`, but the Section 37.2 ownership paragraph does not name Growth in its owner list.

Proposed resolution:

1. Assign the `growth` schema to a bounded **Growth** capability/domain owner.
2. Growth owns referral attribution, affiliate account state and commission calculation records.
3. Growth must not write wallet ledger entries or maintain a parallel cash balance.
4. When a commission becomes payable under an approved policy, Growth emits a validated settlement request/reference; Wallet alone posts the monetary ledger transaction.
5. Refunds, reversals, disputes, fraud holds, payout eligibility and tax treatment must follow approved Finance/Legal rules.
6. Before migration, confirm exact schema owner, service/module boundary, permissions, retention and API/event contract.

**Status:** PROPOSED; owner approval and detailed contracts are still required. No new top-level product navigation module is implied.

## 5. Cross-domain interaction rules

1. A domain owns its tables, migrations, repository and invariants.
2. Another domain must not write directly to those tables.
3. Cross-domain references use stable IDs and owner APIs/events, not cross-schema/shard foreign keys or direct joins.
4. The business transaction and its outbox event commit atomically in the owning domain.
5. Consumers use inbox deduplication and idempotent handlers; event delivery is at-least-once.
6. Projections (feed, search, counters, analytics, leaderboard and balance views) are rebuildable and never replace their source of truth.
7. Money is posted only by Wallet/Finance. Product domains may store commercial facts and settlement references, not their own spendable balance.
8. Sensitive data uses explicit purpose, scope, retention, encryption and audited access.
9. Module dependencies point to approved public contracts; no cyclic domain dependency.
10. A new bounded context or separate runtime requires an ADR, data ownership, migration/operational plan, measurable trigger and acceptance tests.

## 6. Decisions and evidence required to close this proposal

| Decision ID | Proposed outcome | Required approver/evidence | Status |
|---|---|---|---|
| MOD-001 | Eight product modules; Messenger belongs to Social | Product owner approves canonical module list and confirms Messenger scope | OPEN |
| MOD-002 | Conversation/message data remains Social-owned | Product + Social domain owner approve ownership and access boundaries | OPEN |
| MOD-003 | Growth owns `growth.*` schema | Product + Finance + Engineering approve module/schema owner and settlement contract | OPEN |
| MOD-004 | Wallet alone posts monetary entries | Finance owner approves ledger and settlement interface; invariant tests required later | SOURCE-ALIGNED RULE; implementation evidence pending |
| MOD-005 | No separate Messenger service in Phase 0/1 | Architecture owner approves; any later split requires measured trigger and ADR | PROPOSED |
| MOD-006 | No standalone Freelancing module | Preserve Jobs ownership of gigs | SOURCE-ALIGNED; keep unchanged |

## 7. Source references and limitations

- Section 1: conflicting “eight modules” wording and nine-name list.
- Section 4: eight-module architecture list and modular monolith direction.
- Section 5: eight API domain folders; no separate Messenger module folder.
- Section 16.4: schema-navigation matrix places conversations/messages in Social.
- Section 16.6: Social schema includes conversations and messages.
- Section 37.2: explicit ownership statement says Social owns posts/graph/chat.
- Section 16.4 / Section 16.5–16.11: `growth.*` tables exist in the catalog.
- Section 37.2: ownership list omits Growth, which is why this document records a proposal rather than silently closing it.

This document is a source-reconciliation proposal, not a legal approval, deployed architecture, executable schema or implementation claim.
