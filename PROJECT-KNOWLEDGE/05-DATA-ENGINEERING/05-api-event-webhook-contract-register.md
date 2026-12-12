# API, Event and Webhook Contract Readiness Register

 > **Status: PARTIAL / PROPOSED CONTRACT ARTIFACTS ADDED.** This register translates Documentation v4.0 Sections 18, 19 and 37.3 into reviewable requirements. The checked-in OpenAPI and event schemas are proposed baselines; they are not owner-approved, generated from the final Zod source, or implemented.

## 1. Contract sources and schema governance

| Concern | Source-defined requirement | Status |
|---|---|---|
| REST contract | OpenAPI 3.1 under `packages/contracts/openapi`; REST path pattern `/api/v1/<module>/<resource>` | DECIDED |
| Generated client | OpenAPI generates the TypeScript client | DECIDED |
| Shared validation | Section 18 requires shared Zod schemas for frontend/backend | DECIDED requirement; pipeline OPEN |
| Canonical schema authoring | Proposed: shared Zod schemas generate OpenAPI 3.1; OpenAPI generates the TypeScript client | PROPOSED — TECH-001 owner ADR and drift-test proof required |
| Realtime | WebSocket/SSE | DECIDED options; per-use-case selection OPEN |
| Internal service calls | HTTP/gRPC for synchronous contracts; Pub/Sub for async domain events; extraction is later | CONDITIONAL |
| Frontend access | Frontend communicates only with API Gateway | DECIDED |

**Required decision:** approve one reproducible schema pipeline that prevents OpenAPI, JSON Schema, Zod runtime validation and generated TypeScript types from drifting. The current OpenAPI file is a review artifact, not yet generated from the final Zod source. Do not introduce an unapproved generator package.

## 2. Mandatory endpoint contract fields

Every operation must define:

- Method, path, version and operation owner.
- Authentication mechanism and required identity/session assurance.
- Authorization permission, resource scope, tenant/ownership rule and object-level checks.
- Request and response JSON Schema, validation and normalization.
- Success envelope and endpoint-specific 400/401/403/404/409/429/5xx behavior.
- Idempotency applicability, key scope, request hash and replay behavior.
- Pagination/cursor contract and stale-cursor behavior where relevant.
- Side effects, transaction boundary and external-provider boundary.
- Event producer/consumer, event schema/version and PII classification.
- Rate limit policy, body-size limit, trace/correlation IDs and audit requirements.

No endpoint is implementation-ready while any mandatory field is blank or inferred.

## 3. Source-defined endpoint examples

| Operation | Source-defined contract | Authorization / unresolved items |
|---|---|---|
| `POST /api/v1/social/posts` | Bearer identity token; request body contains text, mediaIds and visibility; Idempotency-Key; 201 response returns id, authorId, status, createdAt and version. Server derives author from verified identity. | Explicit example permission: `social:post:create`. Client cannot set owner, moderation status or ledger fields. Full JSON Schema and remaining error/rate-limit details still required. |
| `GET /api/v1/social/feed?cursor=...&limit=...` | Opaque cursor and contract-bounded limit; return postId, authorId, publishedAt and rankReason plus nextCursor. Apply visibility/block/mute filters before ranking. | Cursor scoped to user/filter/version. Stale cursor restart behavior must be documented. Exact permission identifier is not supplied in the source. |
| `POST /api/v1/commerce/checkouts` | storeId, currency, variantId/quantity items, optional shippingAddressRef and Idempotency-Key. Response returns checkoutSessionId, server-priced order summary, currency, totalMinor and paymentIntent state. | Server calculates price/tax/total; ignore client-supplied totals. Provider redirect/token fields stay in adapter; never store PAN/CVV. Exact permission and full response schema are OPEN. |
| `POST /api/v1/wallet/payouts` | Only after market/provider/KYC eligibility approval; accountId, amountMinor, currency, verified destinationRef, Idempotency-Key and step-up. Response state is requested/review. | Finance approval and maker-checker are server-side. No payout timing promise. Real-money flow remains blocked pending legal, provider, KYC and Finance approval. Exact permission/scope is OPEN. |
| `GET /api/v1/commerce/orders/{id}` | Returns order state, item snapshots, totals/currency, payment/refund/dispute status and timestamps. | Buyer or scoped store staff only. State changes use explicit commands, expectedVersion and idempotency. Exact read permission code and complete schema are OPEN. |

This is the complete set of core endpoint examples visible in Section 37.3; it is not a complete platform route inventory. Do not invent route names or permission IDs to fill the gap.

## 4. Shared HTTP, security and consistency rules

- Verify token issuer, audience and expiry; derive actor and tenant from verified server context.
- Validate object scope on every request; normalize inputs; cap request body size; allowlist sort/filter fields.
- Use cursor pagination; protect cookie-authenticated flows against CSRF; rate-limit by user/IP/endpoint as applicable.
- Return stable machine-readable error codes in `{code,message,details,traceId}`. Do not reveal account/email existence.
- Idempotency scope is actor + operation/resource. Persist request hash and terminal response/reference. Same key with a different hash returns 409; same request retry returns the same outcome.
- Never perform external provider calls inside a PostgreSQL transaction.
- Breaking contract changes require a new `/vN`. Deprecation requires owner, migration note and usage telemetry.
- Section 18 also specifies ETag, Cache-Control, Next.js Server Component Cache and TanStack Query stale-while-revalidate; caching must not bypass authorization or expose private responses. Per-route cache policy remains to be specified.

## 5. Standard response and status contract

Success envelope:

```json
{
  "data": "resource-or-list",
  "meta": {
    "nextCursor": "opaque-or-null"
  }
}
```

Error envelope:

```json
{
  "code": "STABLE_MACHINE_CODE",
  "message": "Safe human-readable message",
  "details": {},
  "traceId": "correlation-reference"
}
```

| HTTP status | Source-defined meaning | Endpoint-specific contract required |
|---|---|---|
| 400 | Validation error | Field-level error shape and invalid-input behavior |
| 401 | Unauthenticated | Token/session failure behavior |
| 403 | Forbidden | Permission/scope denial without leaking protected data |
| 404 | Absent or not visible | Resource visibility behavior |
| 409 | State or idempotency conflict | Conflict code, expectedVersion and replay behavior |
| 429 | Rate-limited | Retry guidance and applicable rate-limit metadata |
| 5xx | Transient/unavailable | Retry safety and trace/correlation behavior |

The exact 5xx status mapping, error-code catalogue, retry headers and per-operation response schemas remain OPEN.

## 6. Event contract register

| Event type | Source example | Producer → consumer examples | Contract status |
|---|---|---|---|
| `social.post.published` | Post published | social → feed/search projections, notification | Example only; owner/schema/consumer registry required |
| `commerce.order.paid` | Order paid | commerce/payment adapter → fulfillment, wallet settlement, notification | Example only; settlement must follow verified state |
| `wallet.ledger.posted` | Ledger posted | wallet → balance/statement projections | Example only; wallet remains financial authority |
| `identity.user.status_changed` | User status changed | identity → modules/revocation | Example only; revocation propagation contract required |
| `trust_safety.case.decided` | Case decided | trust_safety → owner module/notification | Example only; sensitive evidence must not enter broad event payloads |

Required versioned CloudEvents-compatible envelope fields: `specversion`, `id`, `source`, `type`, `subject`, `time`, `datacontenttype`, `dataschema/schemaVersion`, `data`.

Each event needs an accountable owner, schema version, producer, consumer, PII class, replay rule and deprecation policy. Payloads contain minimum IDs/fields only; exclude email, phone, tokens and raw financial credentials.

### Delivery and transaction guarantees

- Commit the business row and outbox row in one PostgreSQL transaction.
- Delivery is at-least-once, not exactly-once.
- Consumers use `inbox_dedup(consumer_name,event_id)` and idempotent handlers.
- Acknowledge only after durable consumer state is committed.
- Use bounded exponential backoff with jitter. Attempt/age caps and alert thresholds need owner/SLO evidence; do not invent values.
- Poison events retain sanitized error information, alert and require audited redrive. DLQ applies only if Pub/Sub is enabled; Pub/Sub is not required for the first outbox consumer.

## 7. Webhook contract register

### Incoming provider webhook

- Source-defined route: `POST /api/v1/webhooks/{providerCode}`.
- Verify signature using the provider's current official algorithm against raw request bytes **before parsing**.
- Validate timestamp and replay rules.
- Enforce unique `(provider_code, provider_event_id)`.
- Persist durable inbox/status history before returning 2xx.
- A duplicate event receives idempotent acknowledgement.
- Reconcile out-of-order events against current provider/object state; never regress a terminal state.
- Do not settle business state until the event is verified and internal state is validated.
- Provider selection, signature format and retention remain TBD until provider approval.

### Outgoing customer webhook

**Later / not MVP.** When the Developer Platform is approved, the source requires endpoint ownership/consent, secret shown once and stored encrypted/managed, signed timestamp + raw-body HMAC, event-ID deduplication, configurable retries, pause/delete, sanitized delivery history and replay audit. Do not log secrets or full sensitive responses.

## 8. Cross-document reconciliation findings

1. Section 18 names Payment, Order and Apply as idempotency-key use cases; Section 37.3 also explicitly uses an Idempotency-Key for social post creation. Keep per-operation applicability explicit.
2. Section 18 requires shared Zod schemas; Section 37.3 requires OpenAPI 3.1/JSON Schema and generated TypeScript clients. The schema-authoring direction and drift prevention pipeline are not defined.
3. Section 37.3 specifies the incoming provider webhook path and durable inbox behavior. The actual provider, signature algorithm and retention are intentionally unresolved.
4. Outgoing customer webhooks are explicitly later/not MVP; Developer Platform page entries do not authorize early implementation.
5. Section 37.3 contains five core endpoint examples and five event examples, not a complete API/event inventory. A full route and event inventory must be generated from approved product use cases and module ownership; no missing endpoint is fabricated here.

## 9. Acceptance gate

A contract may move to **READY FOR IMPLEMENTATION REVIEW** only after:
- OpenAPI operation and request/response schemas are committed.
- Runtime validation and generated client are tested for schema drift.
- Authentication, permission, resource scope and ownership are explicit.
- Status/error, idempotency, pagination, rate-limit and cache behavior are documented.
- Transaction, outbox/inbox, event version and PII handling are defined.
- Contract tests cover valid, invalid, unauthorized, forbidden, conflict, retry and duplicate delivery paths.
- Provider webhook tests use provider-approved signature fixtures and replay/duplicate/out-of-order cases.
- Owner and required Security/Privacy/Finance approvals are recorded.

**Current outcome:** PARTIAL. No claim is made that OpenAPI files, generated clients, endpoint handlers, event consumers or payment provider adapters have been implemented.

## 10. Operation-level specification template

Create one record for every approved operation discovered from the Page-to-API Capability Map and approved module use cases. The map is a capability traceability aid, not a list of concrete endpoints. A page action must not become an endpoint until its owning module, use case and business rule are confirmed.

Required operation record:
- operationId, moduleOwner, boundedContext, method, path, API version and lifecycle (proposed/active/deprecated).
- Purpose, actor, authentication mechanism and session assurance.
- Exact permission, resource scope, tenant rule, ownership rule and entitlement rule.
- Path/query/header/body schemas, content type, validation, normalization and unknown-field policy.
- Success status and response schema; stable error codes and endpoint-specific status mapping.
- Idempotency requirement, key scope, request hash and replay behavior.
- Pagination style, cursor scope, limit bounds and stale-cursor behavior.
- Rate-limit policy, side effects, transaction boundary and provider-call boundary.
- Events produced/consumed, event schema version, PII class, data owner and audit action.
- Cache policy, observability fields, contract/security tests, acceptance criteria, reviewers and ADR.

An operation may be marked active only after approved OpenAPI, runtime validation, authorization tests and release evidence exist.

## 11. Source endpoint contract completion matrix

| Source operation | Known from source | Must be specified before implementation |
|---|---|---|
| POST /api/v1/social/posts | Bearer identity token; social:post:create; text/mediaIds/visibility; Idempotency-Key; server-derived author; 201 response fields | Full JSON Schema; media ownership/scan-state rules; visibility policy; moderation transition; all error codes; rate/cache policy; emitted events and audit action |
| GET /api/v1/social/feed | Opaque cursor; bounded limit; visibility/block/mute filtering before ranking; nextCursor; user/filter/version cursor scope | Exact query schema and maximum limit; cursor expiry/staleness behavior; permission policy; cache isolation; ranking fields; empty-page behavior; abuse/rate limits |
| POST /api/v1/commerce/checkouts | Store/currency/variant/quantity/shipping ref; idempotency; server pricing; totalMinor; paymentIntent state; provider adapter boundary | Inventory reservation rules; price/tax/shipping calculation owner; quote expiry; checkout state machine; payment failure/timeout; duplicate/out-of-order callbacks; refund/stock compensation; exact permission |
| POST /api/v1/wallet/payouts | Conditional on eligibility approval; account/amount/currency/verified destination ref; idempotency + step-up; requested/review response; Finance maker-checker | Blocked until GATE-002; after approval define account ownership, limits, available-balance rule, holds, approval matrix, KYC checks, fees, failure/reversal/reconciliation and permissions |
| GET /api/v1/commerce/orders/{id} | Order snapshot, totals/currency, payment/refund/dispute state and timestamps; buyer or scoped store staff; state commands use expectedVersion + idempotency | Full response schema; buyer/staff scope matrix; redaction; version-conflict semantics; pagination for subresources; audit and cache policy |

## 12. Stable error-code governance

The following are required error families, not a complete approved error-code catalogue.

| Family | Required behavior |
|---|---|
| Validation | 400; stable code; field path and safe validation detail; never echo secrets or unsafe input |
| Authentication | 401; generic response; do not disclose account/email existence |
| Authorization | 403 or visibility-preserving 404 as defined per resource; no cross-tenant existence leak |
| Conflict | 409; stable state/idempotency/version conflict code; include safe current-version guidance where allowed |
| Rate limit | 429; document retry guidance and rate-limit headers only when policy is approved |
| Dependency/transient | 5xx; traceId; classify retry safety; never advise blind retry for non-idempotent operation |
| Unavailable/maintenance | 503 where appropriate; Retry-After only when a concrete policy exists |

Error governance:
- Use stable uppercase machine identifiers such as the source example ORDER_STATE_CONFLICT.
- Each code has one owning module, status mapping, safe-message rule and client recovery behavior.
- Never recycle a code for a different meaning.
- Breaking semantic changes require a new code or API version and a migration note.
- Error responses must not expose SQL, stack traces, provider secrets, raw webhook bodies, internal IDs not intended for the caller, or sensitive moderation/KYC evidence.

## 13. Event specification template and source examples

Every event definition must specify: type (entity.verb), event ID, schema version, source, subject, owner, producer, consumers, occurredAt, content type, schema reference, minimum data payload, PII class, tenant scope, ordering key, delivery guarantee, deduplication key, replay authorization/audit and deprecation policy.

| Event | Producer / consumers stated by source | Minimum contract facts to define | Sensitive-data rule |
|---|---|---|---|
| social.post.published | Social → feed/search projections and notification | Post ID, author ID if required, publication/version time, visibility-safe reference, schema version | Do not broadcast private post body or private author contact data |
| commerce.order.paid | Commerce/payment adapter → fulfillment, Wallet settlement, notification | Order/payment reference, currency, amount in minor units, state/version, verified provider reference | No PAN/CVV, bank credentials or full provider payload |
| wallet.ledger.posted | Wallet → balance/statement projections | Ledger transaction ID, account reference, currency, posted state/version; projection rebuild/replay rule | Wallet remains sole financial authority; no secrets or unnecessary identity data |
| identity.user.status_changed | Identity → modules/revocation | User reference, prior/new status, effective time, version/reason class | Do not include email/phone or authentication tokens |
| trust_safety.case.decided | Trust & Safety → owner module/notification | Case reference, decision code, affected object reference, version/effective time | Evidence, reporter identity and sensitive rationale stay in restricted owner domain |

The event data fields above are specification prompts based on event purpose, not approved source payload schemas. Exact JSON Schema, field names, ordering guarantees and retention remain OPEN until each event owner approves them.

## 14. Event delivery and failure-state contract

| Condition | Required behavior | Evidence still required |
|---|---|---|
| Producer transaction | Business row and outbox row commit atomically | Integration test proving rollback leaves neither partial business state nor orphan publish |
| Duplicate delivery | Inbox dedupe + idempotent handler | Duplicate event contract test |
| Consumer transient failure | Bounded exponential backoff with jitter | Per-consumer attempt/age caps, alert threshold and owner/SLO |
| Poison event | Preserve sanitized error; alert; no silent loss; audited investigation/redrive | Operational runbook, access policy, redrive approval and audit trail |
| Out-of-order provider callback | Reconcile with current provider/object state; never regress terminal state | Provider-specific ordering/reconciliation tests |
| Consumer unavailable | Do not acknowledge before durable state | Restart/replay integration test |
| Schema evolution | Versioned event schema; consumer compatibility/deprecation policy | Compatibility test matrix and owner approval |

No exact retry count, retry duration, DLQ retention or alert threshold is inserted because the source leaves these as configuration decisions requiring owner/SLO evidence. Pub/Sub remains optional for the first outbox consumer; a DLQ must not be described as active until the transport is approved.

## 15. Incoming provider webhook processing contract

The source defines POST /api/v1/webhooks/{providerCode}, but the selected provider and its current signature protocol are not known. The provider adapter specification must be completed after provider selection.

Required sequence:
1. Receive raw request bytes with strict body-size and content-type controls.
2. Resolve the configured provider adapter from an allowlisted provider code.
3. Verify signature against raw bytes using the provider's current official algorithm; validate timestamp and replay rules before parsing or acting.
4. Parse and validate the event only after signature verification.
5. Enforce unique (provider_code, provider_event_id); persist durable inbox state and payload hash before returning success.
6. Acknowledge duplicate delivery idempotently.
7. Process asynchronously/idempotently; verify internal object state and provider reference before applying a transition.
8. Reconcile out-of-order or contradictory callbacks against the provider's authoritative object state; do not regress terminal states.
9. Record sanitized status history, correlation/trace reference and audit data.
10. Apply privacy-approved retention; raw callback body is not retained by default.

Provider-specific completion checklist:
- [ ] Provider officially supports the required business and launch market.
- [ ] Current signature documentation and test fixtures are linked.
- [ ] Timestamp/replay and key-rotation rules are documented.
- [ ] Event ID uniqueness and retry semantics are documented.
- [ ] Status mapping and out-of-order behavior are approved.
- [ ] Refund/chargeback/reversal and reconciliation paths are defined.
- [ ] Data processing, residency, retention and incident contacts are reviewed.
- [ ] Sandbox contract tests and production approval evidence are recorded.

## 16. Realtime, caching and transport boundaries

- REST/OpenAPI 3.1 is the default public contract.
- WebSocket or SSE is selected only for a use case that needs server-pushed updates; each channel requires authentication, authorization on subscribe, tenant/object scoping, reconnect/resume semantics, event schema, heartbeat/idle policy and rate limits.
- No realtime channel may bypass the owning module's authorization policy or expose data because the user previously subscribed.
- ETag and Cache-Control are available contract mechanisms. Private user/tenant responses must not enter shared caches without an explicit safe cache key and authorization design.
- Next.js Server Component caching and TanStack Query stale-while-revalidate must follow endpoint cache classification and invalidation rules.
- Per-operation cache duration, stale window, invalidation events and WebSocket/SSE channel names are not specified in the source and remain OPEN.

## 17. Contract test matrix

| Test class | Minimum cases |
|---|---|
| Schema | Valid payload; missing required field; wrong type; unknown-field policy; boundary values; normalization |
| Authentication | Missing, malformed, expired, wrong issuer/audience, revoked session |
| Authorization | Wrong permission; wrong owner; cross-tenant; scoped staff; hidden resource |
| State | Valid transition; invalid transition; stale expectedVersion; terminal state |
| Idempotency | First request; exact retry; same key/different hash; concurrent duplicate |
| Pagination | First page; next page; tampered cursor; cursor from another user/filter; stale cursor |
| Resilience | Provider timeout; transient dependency error; retry safety; rate limit |
| Event | Outbox atomicity; duplicate delivery; consumer crash; replay; incompatible schema |
| Webhook | Invalid signature; stale timestamp; duplicate event; out-of-order event; provider state mismatch |
| Privacy | Sensitive field omitted; log redaction; unauthorized response; cache isolation |
| Observability | Trace/correlation propagation; safe audit event; metrics without PII |

Test execution is implementation evidence and cannot be marked complete in a documentation-only branch.

## 18. API contract closure status

| Area | Documentation status | Remaining work |
|---|---|---|
| Global REST conventions | DOCUMENTED | Convert approved operations to OpenAPI and run lint/drift checks |
| Five source endpoint examples | DOCUMENTED AT EXAMPLE LEVEL | Complete exact schemas, permissions, errors, cache/rate policies and event side effects |
| Full operation inventory | PARTIAL | Derive candidate operations from 483 Page IDs and module use cases; owner approves route boundaries |
| Five source event examples | DOCUMENTED AT EXAMPLE LEVEL | Approve exact payload schemas, owners, consumers, ordering and replay policy |
| Event transport | PARTIAL | Initial in-process/outbox consumer design and future Pub/Sub gate need ADR/evidence |
| Incoming provider webhook | DOCUMENTED AT GENERIC FLOW LEVEL | Provider-specific signature, replay, mapping, retention and test fixtures |
| Outgoing customer webhooks | DEFERRED / NOT MVP | Developer Platform approval and separate security/operations review |
| OpenAPI/Zod source of truth | OPEN | API/Architecture owner ADR and automated drift proof |
| Runtime/API client/tests | NOT IMPLEMENTED | Build only after phase-specific contract approval |

**Current conclusion:** the contract documentation now describes the required endpoint, event, webhook, realtime, cache, error and test behavior. It still does not claim that the full endpoint inventory or exact payload schemas are approved, nor that API code, generated clients, event consumers or provider adapters exist.


## 19. Checked-in contract artifacts

- [OpenAPI 3.1 core API baseline](../../../../packages/contracts/openapi/openapi.yaml) defines the five source endpoint examples plus the generic incoming provider-webhook route. It is PROPOSED, not a complete 483-page API inventory. The payout operation is explicitly BLOCKED by GATE-002.
- [CloudEvents event JSON Schemas](../../../../packages/contracts/events/platform-events.schema.json) define the five source event examples with minimal identifier/state payloads. Payload field choices, owners, PII class, replay and compatibility still require event-owner approval.
- Contract tests and generated TypeScript/Zod artifacts do not yet exist. The [Acceptance and Evidence Matrix](../09-IMPLEMENTATION-CLOSURE/02-acceptance-and-evidence-matrix.md) defines the required cases; all are NOT RUN.
