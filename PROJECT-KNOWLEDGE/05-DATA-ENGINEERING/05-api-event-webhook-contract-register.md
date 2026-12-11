# API, Event and Webhook Contract Readiness Register

> **Status: PARTIAL / CONTRACTS NOT IMPLEMENTED.** This register translates Documentation v4.0 Sections 18, 19 and 37.3 into reviewable requirements. It is not an OpenAPI specification and does not authorize endpoint implementation by itself.

## 1. Contract sources and schema governance

| Concern | Source-defined requirement | Status |
|---|---|---|
| REST contract | OpenAPI 3.1 under `packages/contracts/openapi`; REST path pattern `/api/v1/<module>/<resource>` | DECIDED |
| Generated client | OpenAPI generates the TypeScript client | DECIDED |
| Shared validation | Section 18 requires shared Zod schemas for frontend/backend | DECIDED requirement; pipeline OPEN |
| Canonical schema authoring | Source does not state whether OpenAPI/JSON Schema or Zod is the authoring source of truth | OPEN — Architecture/API owner decision |
| Realtime | WebSocket/SSE | DECIDED options; per-use-case selection OPEN |
| Internal service calls | HTTP/gRPC for synchronous contracts; Pub/Sub for async domain events; extraction is later | CONDITIONAL |
| Frontend access | Frontend communicates only with API Gateway | DECIDED |

**Required decision:** define one reproducible schema pipeline that prevents OpenAPI, JSON Schema, Zod runtime validation and generated TypeScript types from drifting. Do not introduce an unapproved library or assume a code-first/spec-first generator.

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
