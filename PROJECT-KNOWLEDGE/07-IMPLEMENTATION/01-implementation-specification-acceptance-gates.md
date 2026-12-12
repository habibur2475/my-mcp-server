# 37. Implementation Specification & Acceptance Gates (v4.2)

**Current source snapshot:** Uploaded `Documentation v4.0 (1).pdf` (internal title/version `PROJECT_CONTEXT.md v4.2`). This Markdown document preserves the source's implementation requirements and separately labels later user-directed additions; those additions are not represented as source-defined requirements.

This section adds implementation contracts and release gates without changing the lean-stack decisions in Sections 3–36.

## 37.0 Scope and status convention
- **DECIDED:** baseline selected.
- **CONDITIONAL:** only after evidence and ADR.
- **TBD/OPEN:** not a production decision until owner, evidence and approval exist.

Draft numbers, example configurations and market/law names are not approved targets or legal decisions. HRMS, LMS, Ads scale, warehouse, Redis, OpenSearch, Temporal, Go/Python and similar capabilities remain outside MVP unless their explicit gates pass.

## 37.1 Verified technology pins and upgrade policy
The source records version evidence as checked on 09 Dec 2026. This audit found that the exact Next.js 16.5.1 pin's verification date is not established: current package metadata lists 16.5.1, while available release-history evidence places it after 09 Dec. Treat the pin/date as NEEDS EVIDENCE until the npm publish timestamp and repository lockfile provenance are verified. Recheck upstream/provider status on provisioning/release-freeze.

- **Web:** Next.js 16.5.1 exact pin in pnpm-lock.yaml. The official support policy confirms 16.x is Active LTS, but that does not prove the patch pin was available on 09 Dec. Current npm package metadata lists 16.5.1; verify its publish timestamp and pnpm-lock.yaml provenance before claiming a 09 Dec check. Canary/RC is not for production. A scheduled Next.js security release dated 15 Dec 2026 was still upcoming at the source's check date; after its release, affected production code must be tested/upgraded to a patched 16.5.x before sign-off. 16.5.1 is not a permanent “latest” claim.
- **Database:** Cloud SQL explicit major PostgreSQL 18. The source records Cloud SQL's version table (03 Dec 2026) as showing PostgreSQL 18.6 default/current supported. Cloud SQL may update minor/maintenance patches; pin major 18, capture active minor in deployment inventory and verify maintenance policy. PostgreSQL 19 GA on 19 Nov 2026 was not listed in the cited Cloud SQL support list; do not select/commit to 19 for this Cloud SQL target without provider support and a separate compatibility/extension/migration/backup-restore/load-test ADR.
- **ORM:** Prisma + Prisma Migrate is the only selected migration path; review generated SQL. No parallel TypeORM/Atlas path. Exact compatible Prisma/React/NestJS/Node/pnpm patches must be checked against official compatibility at repository bootstrap and pinned in lockfile. Pin container base image by digest and test security patch/rollback in CI.
- **Conditional only:** Redis/Memorystore, Pub/Sub broker (outbox first), OpenSearch, ClickHouse, Temporal, pgvector, Go/Python service, separate worker pool and mobile runtime each require feature trigger, measured evidence, owner, budget/security/privacy review, ADR and acceptance test. A Port name does not mean a vendor service is deployed.

References recorded in source:
- Next.js package: https://www.npmjs.com/package/next
- Next.js support policy: https://nextjs.org/support-policy
- Scheduled security release: https://nextjs.org/blog/upcoming-nextjs-security-release-december-2026
- Cloud SQL PostgreSQL versions: https://docs.cloud.google.com/sql/docs/postgres/db-versions
- PostgreSQL 19 announcement: https://www.postgresql.org/about/news/postgresql-19-released-3449/

## 37.2 Database ERD, ownership, migrations and seed order
Migration-ready DDL must specify every table's column, PostgreSQL type, nullability, default, PK/FK, UNIQUE/CHECK, index, owner, retention/data class and query pattern. Without this, a migration must not merge. Enforce PK/unique business rules in database constraints, not only application pre-checks. No cross-module/shard FK. Financial/audit/history rows are not soft-deleted; corrections use compensating events/entries.

Text ERD (1:N unless stated): identity.users → profiles (1:1), user_emails/devices/preferences (1:N); organizations ↔ users through organization_members (N:N), scoped grants through role_assignments; social.posts → post_media/comments/reactions; conversations → members/messages (conversation-scoped); commerce.checkout_sessions → orders → order_items/payment_intents → payment_attempts/refunds; wallet.accounts → ledger_entries and ledger_transactions → ledger_entries; blog.posts → post_versions; validated earning snapshots → wallet ledger by reference ID; platform.outbox_events → consumer inbox_dedup. Cross-schema links are owner-defined ID/API/event contracts, not FKs or direct joins.

Schema ownership:
- identity: users/profiles/auth mapping/devices/preferences/organizations/membership/roles.
- private_data: KYC documents and restricted PII.
- social: posts/graph/chat.
- quiz: quizzes/versions/attempts/answers.
- forum: categories/threads/votes/reputation.
- commerce: catalog/cart/checkout/orders/inventory/payment intents/refunds.
- wallet: accounts/ledger/payout/reconciliation.
- billing: plans/subscriptions/invoices/fees/tax profiles.
- jobs: companies/jobs/applications/contracts.
- stock_media: assets/licenses/purchases/royalties.
- blog: publications/posts/reading/earning snapshots.
- ads: campaigns/placements/budget reservations/billing attribution.
- support: tickets.
- trust_safety: reports/cases/appeals.
- platform: outbox/inbox/idempotency/audit/notifications/config/module registry.
Analytics/search/feed/counters are projections, never financial authority. A module owns its migrations and repository; no other module writes its tables.

Migration order:
A. Create only required schemas/roles/grants and migration ledger; no optional extensions before approval.
B. Identity principal/profile/email/device and private-data boundary.
C. Organization membership, permission catalog and role assignments.
D. Platform idempotency/outbox/inbox/audit/notification foundation.
E. In-scope domain schemas in roadmap order.
F. Wallet accounts/ledger posting controls, billing and finance constraints before any money flow.
G. Indexes/partitions only from query/retention evidence.
H. Backfills with checkpoints, validation/reconciliation, then cutover.

Seed order: permission codes → global roles/role-permission mapping → system ledger accounts/currency definitions (Finance approval) → feature flags/module registry → reference taxonomies → non-production fixtures. Seeds are versioned idempotent upserts with owner/reason. No production demo users, guessed fee/rate/tax seed, credentials, payment provider or secret. Secrets only in Secret Manager.

Webhook/reconciliation records required by the source:
- platform.webhook_inbox: provider_code, provider_event_id, received_at, payload_hash, signature_verified_at, state, attempt_count, next_attempt_at, processed_at; unique(provider_code, provider_event_id).
- wallet.reconciliation_runs: provider, statement reference, currency, period, status and timestamps.
- wallet.reconciliation_items: run/external reference, internal reference, expected/observed amounts, currency, category, status and resolution reference.
Store only required/redacted callback data or payload hash; retention and raw-body access require privacy/security approval.

### 37.2.1 Migration-readiness acceptance gate

The canonical table catalog is a logical inventory, not executable DDL. Before a table is included in a migration PR, its owner must complete the [Schema Migration Readiness Register](../05-DATA-ENGINEERING/04-schema-migration-readiness.md) for that exact table and attach reviewed SQL.

A table is **READY FOR MIGRATION REVIEW** only when all of the following are evidenced:
1. Every column has an explicit PostgreSQL type, NULL/NOT NULL, default (or explicit no-default), and generated/identity behavior where applicable.
2. Primary, foreign, unique and check constraints are named and defined. FK targets are within the same owning schema and shard; every uniqueness rule is safe under the actual partition/shard key.
3. Index DDL is tied to named query patterns and EXPLAIN/workload evidence. Include unique-key and FK-lookup coverage plus approved hot-path composite/partial indexes. GIN/trigram, partitioning and extensions require measured evidence and approval; do not add blanket indexes.
4. The accountable schema owner, data class, retention/deletion/legal-hold rule, tenant/scope key and canonical read/write query patterns are recorded.
5. Migration ordering/dependencies, expand/backfill/validate/switch/contract steps, checkpoint/reconciliation, rollback or forward-fix plan, and production safety are reviewed.
6. Seed data is versioned, idempotent, owner-attributed and contains no guessed fees, taxes, credentials, secrets, demo users or unapproved provider configuration.
7. Generated Prisma SQL is reviewed; migration is tested on a representative database, with backup/restore and rollback/forward-fix rehearsal appropriate to its risk.

The source gives an initial logical ERD and migration/seed order, but it does not provide all seven evidence groups for every catalog table. Therefore the 152-row catalog is **NOT** blanket approval to generate or merge migrations. Uncompleted fields remain OPEN; do not infer them from neighboring tables.

Webhook-specific acceptance: `platform.webhook_inbox` must enforce unique(provider_code, provider_event_id) and index the pending-work lookup on (state, next_attempt_at). Store the minimum required/redacted callback data or payload hash; raw-body retention/access remains subject to privacy and security approval.

Finance-specific acceptance: wallet ledger entries are immutable after posting; enforce debit/credit balance per transaction and currency before posting, use linked reversal/compensating entries for corrections, and block all money movement until provider, market, legal and Finance gates pass.

## 37.3 API, event and webhook contracts
Contract source: packages/contracts/openapi and packages/contracts/events. OpenAPI generates the TypeScript client. Every endpoint declares method/path, authentication, authorization permission/scope, request/response JSON Schema, validation, status/error codes, idempotency, pagination, side effects, event producer/consumer, PII class and owner.

Success envelope: { data: resource-or-list, meta: { nextCursor } }. Error envelope: { code, message, details, traceId }. Error codes are stable machine names; do not reveal whether an account/email exists. Document endpoint-specific behavior for 400, 401, 403, 404, 409, 429 and 5xx.

Contract examples:
- POST /api/v1/social/posts: verified identity token; social:post:create; body contains text/mediaIds/visibility and Idempotency-Key. Server derives author from verified identity; client cannot set owner, moderation status or ledger fields.
- GET /api/v1/social/feed?cursor=...&limit=...: apply visibility/block/mute filters before ranking; opaque cursor scoped to user/filter/version.
- POST /api/v1/commerce/checkouts: storeId, currency, variantId/quantity items, optional shippingAddressRef and Idempotency-Key. Server prices order; ignore client-supplied price/tax/total. Provider-specific redirect/token fields stay in adapter; never store PAN/CVV.
- POST /api/v1/wallet/payouts: only after market/provider/KYC approval; amount/currency/verified destination reference, Idempotency-Key and step-up. Finance approval/maker-checker is server-side; do not promise payout timing.
- GET /api/v1/commerce/orders/{id}: buyer or scoped store staff only; includes state, item snapshots, totals/currency and payment/refund/dispute status. State transitions use explicit commands, expectedVersion and idempotency.

Shared rules: verify token issuer/audience/expiry; derive actor/tenant from server context; validate scope for every object; normalize input; cap body size; allowlist sort/filter; use cursor pagination, CSRF protection for cookie auth, rate limits and trace/correlation IDs. Same idempotency key + different request hash → 409; retry of same request returns same outcome. Never call external provider inside a DB transaction. Breaking contract gets a new /vN; deprecation has owner, migration note and usage telemetry.

Events use a versioned CloudEvents-compatible envelope: specversion, id, source, type (entity.verb), subject, time, datacontenttype, dataschema/schemaVersion and data. Commit business row + outbox row in one PostgreSQL transaction. Example events: social.post.published; commerce.order.paid; wallet.ledger.posted; identity.user.status_changed; trust_safety.case.decided. Include owner, schema version, producer/consumer, PII class, replay rule and deprecation policy. Payload carries minimum IDs/fields, never email/phone, tokens or raw financial credentials.

Delivery is at-least-once. Use consumer inbox_dedup(consumer_name,event_id) and idempotent handlers; acknowledge only after durable state. Bounded exponential backoff with jitter; attempt/age caps are configuration decisions. Poison events preserve sanitized errors, route to DLQ only if Pub/Sub is enabled, alert and audited-redrive; never silently drop. Pub/Sub is not required for the first outbox consumer.

Incoming provider webhooks: verify signature against raw bytes before parsing; validate timestamp/replay rules; unique provider_code+provider_event_id; persist durable inbox/status history before 2xx; duplicates get idempotent acknowledgement; out-of-order events must not regress terminal state. Provider choice/signature/retention remain TBD until provider selection. Outgoing customer webhooks are later, not MVP: encrypted/managed endpoint secret, signed timestamp + raw-body HMAC, event ID dedupe, retries, pause/delete, redacted attempt history and replay audit.

### 37.3.1 Contract completeness and implementation gates

The following source details are normative for contract authoring and must not be reduced to informal endpoint notes:

- **OpenAPI:** REST contract uses OpenAPI 3.1 under `packages/contracts/openapi`; generated TypeScript client must be checked for drift in CI. Shared Zod validation is also required by Section 18. The canonical authoring direction between OpenAPI/JSON Schema and Zod, including how runtime validation and generated types stay synchronized, is **OPEN**; select one reproducible pipeline and add drift/round-trip tests rather than maintaining independent schemas.
- **Every operation:** record method/path, authn, permission and resource scope, request/response JSON Schema, validation, endpoint-specific status/error behavior, idempotency applicability and scope, pagination, side effects, event producer/consumer, PII class and accountable owner. A sample endpoint is not a complete permission or schema catalogue.
- **Success/error:** success envelope is `{data, meta}`, with `meta.nextCursor` where applicable. Error envelope is `{code, message, details, traceId}`; codes are stable machine names. Account/email existence must not be disclosed. Document 400 validation, 401 unauthenticated, 403 forbidden, 404 absent/not visible, 409 state or idempotency conflict, 429 rate limit and 5xx transient/unavailable behavior for each operation.
- **Idempotency:** source defines key scope as actor + operation/resource; persist request hash and terminal response/reference. Same key + different hash returns 409; same request retry returns the same outcome. Section 18 explicitly names Payment, Order and Apply; Section 37.3's examples also put an Idempotency-Key on social post creation. Therefore applicability must be declared per operation, not assumed to be limited to payments/orders.
- **Transactions/providers:** commit business state and outbox event in one PostgreSQL transaction. Never call an external provider inside a database transaction. Provider calls belong in adapter/workflow handling after durable local state is committed.
- **Events:** use the versioned CloudEvents-compatible envelope (`specversion`, `id`, `source`, `type`, `subject`, `time`, `datacontenttype`, `dataschema/schemaVersion`, `data`). Record owner, producer, consumer, PII class, replay rule and deprecation policy. Payloads carry minimum IDs/fields; exclude email/phone, tokens and raw financial credentials.
- **Delivery:** at-least-once; consumer inbox deduplication plus idempotent handler; acknowledge only after durable state. Use bounded exponential backoff with jitter. Attempt/age caps and alert thresholds remain configuration decisions requiring owner/SLO evidence. DLQ is conditional on Pub/Sub being enabled; Pub/Sub is not required for the first outbox consumer.
- **Incoming provider webhook:** `POST /api/v1/webhooks/{providerCode}`; verify the provider's current official signature algorithm over raw bytes before parsing; validate timestamp/replay; enforce unique `provider_code + provider_event_id`; persist durable inbox/status before 2xx; acknowledge duplicates idempotently; reconcile out-of-order events without regressing terminal state. Do not settle business state until the event is verified and internal state is validated. Provider, signature format and retention remain TBD until selected.
- **Outgoing customer webhooks:** later Developer Platform capability, not MVP. Endpoint secret is shown once and stored encrypted/managed; signed timestamp + raw-body HMAC; event-ID dedupe; endpoint ownership/consent; configurable retries; pause/delete; sanitized attempt history and replay audit. Never log secrets or full sensitive responses.

The linked [API, Event and Webhook Contract Readiness Register](../05-DATA-ENGINEERING/05-api-event-webhook-contract-register.md) tracks source-defined examples and unresolved contracts. Its presence does not mean the OpenAPI files, generated client, handlers or provider integration have been implemented.

## 37.4 Page ID and UI-state coverage

Existing TP001–TP466 IDs are immutable; do not reuse or renumber. New IDs are append-only. Section 37.4 additions TP467–TP483 remain unchanged. HRMS, LMS and Developer Platform are not MVP without product/phase approval.

### Existing source-defined additions TP467–TP483

- TP467AUTH18 Active Sessions & Devices — /settings/security/sessions
- TP468AUTH19 Device Detail / Revoke — /settings/security/sessions/[deviceId]
- TP469ORG01 Organization Overview — /org/[orgSlug]
- TP470ORG02 People & Teams — /org/[orgSlug]/people
- TP471ORG03 Invite & Membership — /org/[orgSlug]/people/invite
- TP472HRMS01 Employee Record — /org/[orgSlug]/hr/people/[employeeId]
- TP473HRMS02 HR Workflow Inbox — /org/[orgSlug]/hr/workflows
- TP474LMS01 Learning Catalog — /learn
- TP475LMS02 Course Detail — /learn/courses/[slug]
- TP476LMS03 Course Player & Progress — /learn/courses/[courseId]/learn
- TP477LMS04 Assessment — /learn/assessments/[assessmentId]
- TP478LMS05 Certificate Detail — /learn/certificates/[certificateId]
- TP479LMS06 Instructor Course Studio — /learn/studio/courses
- TP480DEV01 Developer Apps — /developers/apps (later)
- TP481DEV02 Webhook Endpoints — /developers/webhooks (later)
- TP482DEV03 Webhook Delivery History — /developers/webhooks/[endpointId]/deliveries (later)
- TP483ADM34 Launch Readiness & Compliance — /admin/launch-readiness (staff-only + MFA)

### User-directed standalone Freelancing additions TP484–TP496

These entries are an explicit product addition requested during reconciliation; they are not original Documentation v4.0 Page IDs. Jobs and Freelancing are separate top-level user experiences, while the Phase 0/1 implementation may share the `jobs.*` bounded context/schema. No separate microservice or database schema is implied.

- TP484FRE01 Freelancing Home — /freelancing
- TP485FRE02 Freelance Service Search — /freelancing/search
- TP486FRE03 Freelance Service Detail — /freelancing/services/[slug]
- TP487FRE04 Freelancer Directory — /freelancing/freelancers
- TP488FRE05 Freelancer Profile — /freelancing/freelancers/[username]
- TP489FRE06 Freelancer Dashboard — /freelancing/seller
- TP490FRE07 Manage Freelance Services — /freelancing/seller/services
- TP491FRE08 Create Freelance Service — /freelancing/seller/services/new
- TP492FRE09 Edit Freelance Service — /freelancing/seller/services/[gigId]/edit
- TP493FRE10 Client Orders — /freelancing/client/orders
- TP494FRE11 Seller Orders — /freelancing/seller/orders
- TP495FRE12 Freelance Contract & Milestone Workspace — /freelancing/contracts/[contractId]
- TP496FRE13 Freelance Dispute & Resolution — /freelancing/contracts/[contractId]/dispute

Freelancer is a source-defined Capability Role (profile + skill verification) under Section 29.2. Exact per-action permission IDs, service review/publish states, package schema and contract transition matrix remain OPEN. Existing source IDs TP293JOB08–TP295JOB10 and TP307JOB22 remain unchanged in the Jobs catalog for traceability; route compatibility/redirects from /gigs and /talent must be decided before implementation.

### Common UI-state and page-family acceptance

Common states include skeleton/loading, empty/no results, stale/refreshing, field validation, saving/queued/processing, success/receipt, retryable/terminal error, offline/partial failure, expired session/step-up/401, forbidden/403, not found/404, conflict/409, rate limited/429, unavailable/503, locked/suspended, expired/cancelled/refunded and quarantined upload.

Freelancing-specific acceptance additionally covers:
- Public discovery: published-only visibility, filter/cursor state, no-results and stale-cursor recovery.
- Seller workflows: draft/submitted/review/approved/rejected/paused states only after the state model is approved; seller ownership and optimistic-concurrency conflict.
- Orders/contracts: buyer/seller visibility, pending/delivered/revision-requested/accepted/completed/cancelled/refunded/disputed/held states only where supported by the approved state machine.
- Milestones: due/overdue/accepted states, amount/currency consistency and audit history.
- Disputes: evidence upload/quarantine, restricted staff access, resolution/appeal states and retention policy.
- All actions require server-side permission, resource-scope and state-transition checks. Frontend tab/page visibility is never authorization.

Test keyboard, screen reader, focus, responsive layouts and reduced-motion behavior; run E2E/visual/accessibility tests for each page family. Money movement remains blocked until provider, market, KYC, legal and Finance gates pass.

## 37.5 Bangladesh launch compliance matrix — OPEN, not a legal conclusion
Bangladesh is treated as a possible launch market for planning only. This is not a legal opinion that any particular law applies, that registration is or is not required, or that the product is compliant. Each row remains OPEN until Bangladesh-qualified counsel and the domain owner attach current official text/guidance, effective date, applicability analysis and written approval. Counsel identifies the applicable authority/source.

Rows requiring review:
- Entity/marketplace model: platform operator, merchant of record, seller/creator/contractor relationship, local entity/registration and cross-border control. Owners: Legal + Finance.
- Payments/stored value/wallet/payout/FX: cash-in/out, credits, escrow, marketplace settlement, merchant acquiring, local rails, cross-border flows and provider eligibility. Owners: Legal/Compliance + Finance. Until sign-off, real-money wallet/top-up/payout/escrow is disabled; non-cash credits get separate review.
- AML/KYC/KYB/sanctions: verification tiers, screening, transaction monitoring, retention/escalation. Owners: Compliance + Legal. No vendor/threshold is approved here.
- Tax/invoice/withholding/accounting: fees, subscriptions, digital goods, ads, creator/seller payouts, cross-border settlement and records. Owners: Bangladesh tax adviser + Finance. No tax rate/threshold is set here.
- Consumer/e-commerce: seller disclosures, price/fee/tax display, delivery, cancellation, refunds/returns, complaints/disputes, pre-order/escrow. Owners: Legal + Product/Ops.
- Privacy/data protection/cookies/children/cross-border/residency: purpose, lawful basis/consent, rights, retention/deletion/legal hold, processors, transfers, guardian rules and breach duties. Owners: Privacy counsel + Security.
- UGC/IP/copyright/ads/moderation: notice/takedown/counter-notice, repeat infringer, evidence preservation, ad labeling/advertiser identity, targeting/archives, sensitive categories and creator licensing. Owners: Legal + Trust & Safety + Ads. Do not claim DMCA/DSA or foreign-law compliance unless counsel confirms scope.
- SMS/telecom/marketing: OTP provider terms, marketing consent/unsubscribe, sender identity and suppression. Owners: Legal + Growth/Ops.
- Employment/HR data: employee vs contractor status, HR records, sensitive documents, payroll/benefits if considered. Payroll is not MVP.
- Security/records/government requests: incident notice deadlines, logs, lawful request verification, evidence retention and disclosure. No deadline is invented.

Every row must record jurisdiction/sub-product, official source URL/clause, checked/effective date, applicability, decision, accountable owner, reviewer, approval date, next review trigger and customer-facing copy. Country launch is blocked for a feature while a material row remains OPEN.

## 37.6 Authentication, session recovery and device lifecycle
Identity Platform is credential/MFA authority. App DB stores provider mapping, profile, consent/security events and minimum device metadata—not password/MFA secrets or refresh tokens. Bootstrap: verify signed token issuer/audience/expiry → map provider subject → idempotently create/update internal user → evaluate account/region status → issue app session under the chosen documented model.

Before coding, Security ADR must choose and test Identity Platform server-session-cookie vs supported client-token model, cookie flags/CSRF, refresh/revocation behavior and step-up policy. Do not assume instant revocation or complete provider session listing.

Device lifecycle: pending → active → revoked. Store opaque device reference, client type, last_seen, revoked_at and encrypted push token only when needed. Do not store bearer/refresh token or unnecessary precise location. If provider lacks per-device sessions, label the UI “recognized devices/activity,” not “all active sessions.”

Recovery lifecycle: requested → proof pending → review/cooling-off (only if risk policy requires) → completed/denied. Prevent account enumeration, rate-limit attempts, notify verified old contact when safe, and require re-verification/step-up for email/phone/MFA/payout-destination changes. Durations/proof strength/retention are owner decisions. Support cannot bypass MFA or impersonate outside approved, time-bound, reasoned and audited workflow.

## 37.7 Permission evaluation, conflicts and delegation
Section 29 is the canonical role/permission model. Phase 0/1 evaluates permissions through one in-process NestJS authorization module in the modular monolith; do not add a separate policy service. The authorization library remains an ADR decision. Authorization is fail-closed and server-side. Evaluate in order: (1) authenticated principal and active account; (2) resource exists and is not blocked/suspended; (3) tenant/resource scope matches; (4) active non-expired grant and requested permission; (5) entitlement/limit; (6) policy predicates (ownership, KYC, country, trust, workflow state); (7) step-up or dual approval for sensitive action.

Any explicit deny, invalid scope, conflict or missing policy data wins over allow. Multiple grants add permissions only within their scopes; “highest role wins” is not a rule. Entitlement does not grant permission; permission does not bypass a limit/legal policy.

Delegation: a grantor may delegate only permissions they can manage, within same/narrower scope. No self-elevation, platform-staff/finance approval grant, cross-tenant grant or extension beyond grantor validity. Temporary elevation has reason, approver, start/expiry, review and revocation. Staff break-glass is isolated, step-up protected and immutable-audited. Maker/checker must be different principals for payout/fee-rule/high-impact actions. Revoke/role change emits identity.access_changed and invalidates/version-controls cached grants.

## 37.8 Wallet, refund, chargeback and reconciliation
Each posted transaction has at least two positive BIGINT minor-unit entries in one currency; sum(debit)=sum(credit) per transaction/currency; account/currency must match; idempotency_scope+key is unique; posted_at is immutable.

Wallet posting runs in one DB transaction: lock affected accounts in deterministic order, validate state/available funds and balance, insert entries, move transaction draft→posted and write outbox event atomically. Only wallet service role may post. Balance projection is rebuildable and never authoritative. Available funds cannot go below zero unless a separately approved receivable/overdraft account/policy exists.

Refund: create request against original payment intent; validate currency and remaining refundable amount; persist provider idempotency key; call provider outside DB transaction; process callback idempotently. Successful partial/full refund creates linked compensating ledger entries; never edit original payment/order/ledger rows.

Chargeback/dispute is a separate case with evidence, provider deadline, provisional hold/reserve and maker-checker decision. Win/release, loss/debit, fee and seller liability are linked adjustments under approved policy; no silent clawback. Cross-currency requires explicit FX transaction with source/target currency, rate source/time and paired ledger postings.

Payout lifecycle: requested → risk review → approved (two-person where required) → submitted → settled or failed/cancelled/reversed. Provider timeout is unknown/pending, not failure; query/reconcile before retry. Reconciliation compares provider statements/settlement, internal payment attempts/refunds/payouts and wallet ledger/bank settlement. Classify missing, duplicate, amount/currency mismatch, delayed and fee/FX difference. Runs/items are reproducible, idempotent, versioned and linked to evidence. Auto-resolve only deterministic exact matches; exceptions require owner and signed resolution.

## 37.9 Revenue attribution, distribution and fraud adjustment
Wallet ledger is the financial source; earning_snapshots are estimates only. Each earning fact records immutable source_event_id/source_type/source_id, payee, currency, policy/rule version, accounting period, eligibility reason, validation status and calculation inputs.

Attribution windows, event weights/caps, membership-pool allocation, author/affiliate/ad share, quality/fraud thresholds, hold/release, tax and payout eligibility remain OPEN product/finance/legal decisions. Do not infer approved values from examples in Sections 15/27.

Deterministic close: freeze rule version/effective time → dedupe source events → exclude invalid/self/duplicate/refunded events by documented rule → calculate eligible net revenue after approved refunds/fees/tax → allocate weights at minor-unit precision with deterministic residual handling → preview and reconcile counts/amounts → Finance approval → post balanced pending/available ledger transactions with idempotency key and source link.

Same inputs/version must produce identical output. A changed rule creates a new version and adjustment, not mutation. Fraud signals initially hold/review rather than auto-delete earnings; reviewer records evidence/reason, creator can appeal, approved correction posts linked reversal/adjustment and notification.

## 37.10 Organizations, HRMS and workflow rules
identity.organizations/organization_members define the tenant boundary; company/store/team queries include organization_id/store_id scope. Organization: draft → active → suspended/closed. Membership: invited → active → suspended/removed. Invitation is single-use, hashed token, expiry, role/scope preview, accept/decline/revoke audit. Membership/role update, owner transfer, team move and offboarding produce versioned events. Removing a member revokes app access and assigned sessions/keys according to provider capability. Owner cannot delete last active owner; transfer requires step-up and explicit acceptance.

HRMS is a separate conditional module, not MVP. If approved, use hr-owned schema, minimal employee profile, effective-dated employment/team/manager records, workflow definitions/instances/tasks and private document references. Payroll/health/identity data need stricter grants. Joiner/mover/leaver/leave/request states record requester, approver, expectedVersion, timestamps, reason and audit. No self-approval for privileged access; no history deletion; scope-limited HR roles; employee self-view/correction; data minimization and market-specific retention. Payroll/benefits excluded until employment/tax counsel signs.

## 37.11 LMS / Course / Enrollment / Assessment / Certificate / Earnings
LMS is not in the current module list; it is a conditional future bounded context, not a Phase 0/1 commitment. Product must approve audience, content rights, accessibility, instructor model, minors, certificate meaning, price/tax/payout and launch market before scaffold.

If approved, learning schema owns courses, immutable course_versions, modules/lessons, enrollments, idempotent lesson_progress, assessments/assessment_versions, attempts/answers, certificates and review/audit records. Course lifecycle: draft → review → published → archived. Published version is immutable; edits create a new version. Enrollment: active → completed/withdrawn/expired under disclosed policy. Progress is server-validated/idempotent and resumable. Answer keys remain server-only; scoring/retry rules are versioned. Certificate is unique to learner+course_version, verifiable and revocable with reason/audit. Reuse Quiz through its public API/contract; do not duplicate canonical attempts/answer keys or cross-schema join.

Completion events emit only after versioned criteria pass. Certificates are not financial proof. Optional instructor earnings/paid enrollment settle through existing wallet ledger with approved rule version, refunds/chargebacks and market-specific tax review; no separate balance.

## 37.12 QA acceptance, security, migration, release and rollback
Definition of Ready: named owner, scope/phase, wireframe + Page ID, full UI states, OpenAPI/event schemas, module/data owner, authorization matrix, privacy/data class, success/error/failure behavior, tests, dashboards/alerts, migration/backfill, operations and rollback/runbook plan; country/provider/legal gate for money, ads, identity or regulated data.

CI acceptance: type/lint/build; unit/integration/contract/E2E; permission/IDOR tests; ledger invariants for money paths; migration lint + production-like rehearsal on representative anonymized data; dependency/secret/SAST/container scans; accessibility and visual state tests; failure/retry/idempotency tests; approved load-target test. Target must be signed before testing. Coverage is risk-based; Section 21 percentages are proposed team policy until Engineering approves.

Release: domain-owner PR review → CI → dev → staging → expand migration/backfill/verify → feature flag OFF → approved canary/rollout → watch service dashboard/error budget → owner sign-off → flag ON. No production money feature before Finance + Security + Legal/provider approvals. Rollback covers app/image rollback, flag kill switch, consumer pause/replay, DB compatibility and data repair. Database rollback uses forward-compatible fix/compensating entries, never deletion of posted ledger/history.

Approvers: Product (scope/UX), domain Engineering (contract/data), Security (threat/access), SRE (restore/monitor/rollback), Finance (money), Legal/Privacy (market-specific). Rejections/waivers require owner, reason, expiry/review and evidence.

## 37.13 Per-service DR / RPO / RTO
No RPO, RTO, restore-time or data-loss target is approved. Each service owner must document data class, dependencies, backup/replication, restore point, target RPO/RTO, region/residency, failover steps, validation query, communications, rollback, drill result and approver.

Services to cover: Cloud SQL; GCS media/documents; Identity Platform + identity mapping; GKE/Terraform/Artifact Registry; outbox/Pub/Sub if enabled; payments/wallet/provider callbacks; search/analytics/feed projections; notification provider. Search/analytics/feed projections rebuild from PostgreSQL/outbox and are not source-of-truth. No cross-region copy before legal approval. A service is not DR-ready until restore/failover evidence and approver are attached.

## 37.14 Capacity, load model and FinOps
No launch traffic, peak RPS, registered/active user count, read/write ratio, storage growth, egress, node count, Cloud SQL tier, monthly budget or unit-cost figure is approved.

Capacity brief must collect launch cohort/growth, burst windows, per-route reads/writes, concurrency/hot keys, payload/media sizes, upload/download mix, retention/deletion, region/Dhaka RTT, third-party quotas and failover headroom. Evidence: k6 profile, production-like data distribution, quota/zone availability and observed CPU/memory/connection wait/I/O/latency/error budget.

Cost model (amounts TBD): regional GKE management, node VMs/disks/network, Cloud SQL compute/storage/backup/HA, GCS bytes/operations/egress, external LB, Cloudflare, Identity Platform MAU/phone auth, email/SMS/push, Pub/Sub only if used, log/trace retention, support/third-party fees. Finance owns monthly ceiling/alerts; Platform/SRE owns per-service estimates/budget labels; Product approves unit economics. Budget alerts are not guaranteed spend caps. Re-price with official calculator at procurement. HPA/node/DB caps are set only after approval.

## 37.15 Security and incident response
Classify public/internal/confidential/restricted data; map fields to purpose, access role, encryption, retention, export/delete and audit. Use Secret Manager/Workload Identity, least privilege, staff MFA, short-lived access, scans, validation, upload quarantine, safe logging (no tokens/payment/identity documents), tested backup and access review.

Threat model: account takeover, cross-tenant IDOR, privilege delegation, webhook replay, double spend, fraudulent payout, malicious upload, spam/scam, data exfiltration and admin compromise.

Incident playbook: assign incident lead → classify impact without exposing secrets → contain (revoke credentials/sessions, disable feature/provider/flag, isolate workload) → preserve sanitized evidence/timeline → identify affected users/data/financial entries → restore/verify source of truth → counsel decides regulator/user/provider notice and deadline → approved communication → reconcile financial impact → post-incident review and corrective tests. Contact tree, severity definitions and notification windows require Security/Legal approval. Run a tabletop before production and repeat at risk-owner cadence.

## 37.16 Analytics taxonomy, data quality and metrics
Analytics is not the ledger and does not justify ClickHouse in MVP. Event envelope includes event_id, event_name (entity.verb), schema_version, occurred_at UTC, received_at, module, source, pseudonymous actor or allowed anonymous session ID, entity_id, consent/purpose flags, correlation_id and minimal properties. Never include email, phone, auth token, raw message, KYC, payment credentials or free-text PII. Identity joins are permissioned and purpose-limited.

Candidate taxonomy: identity.account_created; social.post_published; social.feed_item_viewed; quiz.attempt_submitted; commerce.checkout_started/order_paid/refund_completed; wallet.ledger_posted; notification.delivery_state_changed; trust_safety.report_decided; future learning.course_completed and ads.impression/click/conversion only after approval.

Event registry records producer/consumer, definition, property schema, PII class, retention, dedupe key, owner and version/deprecation. Metric dictionary records formula/denominator/window/cohort/exclusions/source-of-truth/latency/owner/decision use. Numeric targets need separate approval.

Quality controls: schema validation and unknown-version quarantine; idempotent dedupe; late/out-of-order/clock-skew rules; null/range/enum checks; event-volume vs source-transaction reconciliation; privacy review; dropped/duplicate/late-event dashboard; rebuild and data-quality incident runbook. A client impression/reading event alone is not a verified billable/earnable fact. Warehouse choice is conditional on measured PostgreSQL SLO/storage impact and privacy/cost review.

## 37.17 Notification guarantees and abuse controls
In-app notifications persist with the originating business transaction/outbox and are queryable after commit. External email/SMS/push is best-effort provider delivery, not exactly-once or guaranteed. States: queued → submitted/accepted → delivered (only with provider receipt), or failed/retrying/suppressed/expired. Do not call provider-accepted “delivered.”

Preferences are category/channel scoped; transactional/security and marketing rules are separate and counsel-checked. Require consent, unsubscribe, bounce/complaint suppression, quiet hours/timezone, per-recipient/sender abuse limits, duplicate-campaign protection and template approval. Sensitive account/security alerts follow approved security policy. Avoid private content in lock-screen payload. Provider, SLA, retry caps, quiet-hour exceptions and retention remain TBD.

## 37.18 Search relevance and rebuild
v1 uses PostgreSQL full-text projection from owner APIs/outbox; source rows remain PostgreSQL. Index only approved public/entitled documents. Apply visibility, block, deletion, tenant and moderation filters before scoring/snippets. Ranking signals (text relevance, recency, quality) are versioned/explainable; weights/tie-breaks/language defaults require Product decisions and judged query set. No sensitive attributes/personalization without privacy approval.

Rebuild: create versioned projection → checkpoint source/outbox → idempotent backfill → replay newer events → compare counts/checksums and judged relevance → shadow-query latency/error comparison → controlled route/alias switch → monitor → rollback to previous index. OpenSearch only if PostgreSQL search SLO/relevance fails measured acceptance and ADR approves cost/security/backup/rebuild. Synonyms/boosts/pin/block rules are versioned/audited.

## 37.19 Ads attribution, billing, privacy and fraud
MVP ads are House Ads/Boost as phased; full auction/self-serve is later. Initial decision logic stays in NestJS; no Go decision service or numeric latency target. Placement/cadence/frequency/floor/age/region/attribution examples are illustrative only, disabled by default and not approved.

Serving flow: check feature/market/age/consent/plan/placement → eligible reviewed creative → atomically reserve budget with unique decision/idempotency key → return disclosed sponsored card → record versioned impression/click/conversion → dedupe/validate → calculate billable amount under approved viewability/attribution definition → reconcile spend/reservation/provider invoice → post charges/refunds/adjustments through wallet ledger. Auction score, cadence, viewability, click window, conversion priority, frequency cap, advertiser credit, tax and billing remain TBD. Ad event alone does not debit wallet.

Default to contextual/minimal. Personalization/retargeting, sensitive categories, child targeting and cross-site identifiers stay off until market legal/consent review. Provide hide/report/“why shown” controls and auditable preference history. Fraud review requires evidence/appeal; model scores cannot silently bill or auto-refund. Correct billing with linked reversal/credit note and immutable reason.

## 37.20 Moderation, decisions and appeals
Report lifecycle: submitted → triaged → assigned → evidence review → action/no-action → closed. Content/account action records policy version, reason code, scope, actor, timestamp, evidence reference and owner-module event. Explicit action states include visible, limited, removed, restored and account restricted. Do not directly delete evidence/audit.

Automated classifiers may prioritize/label. High-impact/permanent enforcement, payout/fraud conclusions or legal takedown require policy-defined human review unless Legal approves another process.

Appeal lifecycle: submitted → eligibility check → independent reviewer assigned (not original decision-maker where practicable) → evidence/response → upheld/reversed/modified → notify requester and owner module. Appeal window, queue priority and child-safety escalation are market policy/legal/ops decisions. Use least-privilege evidence access, legal-hold/retention matrix and immutable staff audit. Test duplicate/malicious reports, reviewer conflict, appeal after account change, evidence access, restore/republication, missed notification, policy-version change and audit reconstruction.

## 37.21 Open Decision Register
- Bangladesh law/entity/payment/tax/privacy/consumer/content/age/telecom applicability — Owner: Bangladesh-qualified Legal + Product/Finance/Privacy; evidence: current official text/provider terms, applicability memo, effective date and customer copy. OPEN until signed.
- Payment provider, merchant entity, settlement currency/rail, refunds, KYC/KYB, payout/FX — Finance + Legal/Compliance; evidence: written provider eligibility/terms, reconciliation test and counsel sign-off. OPEN; money movement disabled.
- Next.js patch/security release and Cloud SQL PostgreSQL major/minor — Platform/Security; evidence: official sources, CI/staging compatibility and provider inventory. Cloud SQL PostgreSQL 18 support is corroborated by current Google Cloud release/version documentation; the active minor must be rechecked in the target project. Next.js 16.5.1 is currently listed in the npm package registry, but its claimed 09 Dec verification date remains NEEDS EVIDENCE; recheck lockfile provenance and current security patches at release freeze.
- Application SLO, load profile, HPA/node/DB sizes, budget/unit economics, each service RPO/RTO — Product + SRE/Platform + Finance; evidence: demand model, representative test, restore drill and current provider pricing. OPEN.
- Identity session/revocation/MFA/recovery — Security; evidence: current Identity Platform docs, behavior test, threat model and privacy review. OPEN until ADR.
- Redis/OpenSearch/ClickHouse/Pub/Sub/Temporal/Go/Python/extra worker activation — relevant Engineering + SRE; measured bottleneck/feature, acceptance test, cost/security/privacy comparison and ADR. Default: NOT REQUIRED.
- HRMS/LMS/API webhooks/full Ads — Product + Legal + domain owner; approved brief, market/data/abuse review and roadmap gate. CONDITIONAL/FUTURE, not MVP.
- Attribution weights/holds, ad cadence/frequency, fraud thresholds, notification retries/retention, moderation appeal windows — Product + Finance/Legal/Ops; experiment/policy/provider terms, appeal and audit test. OPEN; no numeric defaults.

A decision closes only with decision record, evidence link, owner, approver, date, affected sections and implementation/test ticket. Review at every production release and whenever country, provider, data flow, SLO or feature scope changes.

## Source change log — v4.2 (09 Dec 2026)
The source says section numbering, Section 16/36 and earlier corrections were retained. Sections 3, 16, 17, 22, 24 and 34 reorganized technology decisions into Phase 0/1 versus later/conditional: GCP/Delhi GKE target; Next.js/NestJS/PostgreSQL; Cloud SQL/GCS/Cloudflare; managed Identity Platform; Pub/Sub only when needed; GCP managed observability. Redis/OpenSearch/Temporal/ClickHouse/Kafka/Go/Python/Argo CD/Mobile deferred behind metric + ADR gates. Section 37 adds implementation contracts, launch-market compliance matrix, Page ID/state coverage and verified Next.js/PostgreSQL version policy. Local legal decisions, payment/provider eligibility, quantitative SLO/RPO/RTO/cost/load values still require named owner, evidence and sign-off.

Document Version 4.2 · Last updated: 09 Dec 2026. Living document; Section 37 adds implementation specification.
