# 03–04. Technology Stack and High-Level Architecture

## 3.1 Architecture and vendor policy

Start with GCP as the only cloud provider. Use standards such as OIDC, OpenAPI, SQL, and OpenTelemetry, but put only integrations that are actually used behind Ports/Adapters. Do not prematurely abstract or install every possible vendor integration.

The selected production edge path is:

Cloudflare DNS/CDN/WAF → GKE Kubernetes Gateway API controller → Google Cloud external Application Load Balancer

Do not add a separate Envoy Gateway. Google Cloud Identity Platform handles sign-in/authentication; the application API controls authorization, roles, and permissions. Do not use Apache. Nginx is only a fallback reverse proxy for a single-VM deployment.

## 3.2 Technology stack

| Area | Selection | Rationale / condition |
|---|---|---|
| Web | Next.js 16.5.1 (exact patch pin and 2026-12-09 verification date as stated by the source; not independently re-verified in this documentation pass; see Section 37.1) + React + strict TypeScript | SSR/streaming, SEO, and a large ecosystem |
| Styling/UI | Tailwind CSS + Radix/shadcn + design tokens | Fast development, accessibility, reuse |
| Data fetching | TanStack Query + Zod + generated OpenAPI client | Type safety and simpler caching |
| Mobile | Responsive web/PWA first; React Native (Expo) only after mobile demand is validated | Code reuse |
| Core backend | NestJS (Fastify adapter) + TypeScript | Modular architecture and dependency injection |
| ORM/migrations | Prisma + Prisma Migrate; review generated SQL and use handwritten SQL when needed | Type-safe schema and controlled migrations |
| High performance | Not in Phases 0/1. Add a Go service only if a measured CPU/concurrency bottleneck exists | Requires profiler/throughput evidence and an ADR |
| AI/ML | Not in Phases 0/1. Add a Python/FastAPI worker only for a proven, specific ML feature | Requires feature-specific evaluation and model benchmarks |
| Database | GCP Cloud SQL for PostgreSQL major version 18 (managed minor version; see Section 37.1); add pgvector only for a demonstrated semantic/vector-search need | Transactional source of truth; PostgreSQL full-text search for v1 |
| Cache | No cache service initially. Add managed Memorystore Redis only if profiling or a feature need justifies it | Cache must not become the source of truth |
| Event bus | Transactional outbox first; use GCP Pub/Sub when decoupled asynchronous events are needed. Do not start with NATS/Kafka | Assume at-least-once delivery and make consumers idempotent |
| Workflow | No workflow engine in the MVP; consider Temporal later | Add only if durable retries/compensation become complex; it is not a replacement for the business ledger |
| Search | PostgreSQL full-text search for v1; OpenSearch only if search SLOs are not met | Keep behind SearchPort |
| Payments/payouts | Define PaymentPort; select a provider after launch-market eligibility, payout coverage, and compliance checks | Do not choose a processor before checking the country, merchant entity, and provider terms |
| Storage/CDN | Private Google Cloud Storage buckets + signed URLs; Cloudflare CDN/WAF at the edge | Keep storage behind StoragePort |
| Media | GCS direct upload initially; add an FFmpeg/HLS worker when a video feature ships | Keep media integration behind MediaPort |
| Authentication | Google Cloud Identity Platform for managed sign-in. Verify login, MFA, data processing, and cost before launch. The app owns profiles and roles | Keep authentication behind AuthPort |
| Feature flags | Simple database/configuration-based flags in the MVP; consider OpenFeature later if needed | Vendor-neutral approach |
| Analytics | Minimal first-party events initially; no ClickHouse or self-hosted PostHog in Phases 0/1 | Select an analytics warehouse only after measuring event volume and privacy needs |
| Observability | OpenTelemetry → GCP Cloud Logging, Monitoring, Trace, and Error Reporting | Vendor-neutral telemetry |
| Infrastructure | GKE Standard regional cluster in Delhi + Terraform + GitHub Actions + Artifact Registry | Consider Argo CD later only if release/team complexity requires it |
| Email/SMS/Push | Choose one transactional email/SMS provider per channel after delivery tests in the target country; use FCM/APNs for push when mobile ships | Avoid enabling multiple vendor integrations early |

## 3.3 Implementation baseline

For Phases 0/1, use TypeScript end-to-end:

- Next.js/PWA
- NestJS/Fastify modular monolith
- Prisma
- PostgreSQL

Production target stated in the source:

- GCP Cloud SQL
- Google Cloud Storage (GCS)
- Google Cloud Identity Platform
- Cloudflare edge
- GKE Standard regional cluster in Delhi (Section 17)
- Terraform
- GitHub Actions
- Artifact Registry
- OpenTelemetry and GCP-managed observability

When asynchronous events are needed, use a transactional outbox with Pub/Sub. Add separate Go/Python services only after profiler evidence or a demonstrated ML requirement, and only after the optional-component trigger and ADR are approved.

## 4. High-level architecture

The intended request path and logical components are:

```text
Web (Next.js) / PWA first
React Native mobile later, if demand is validated
        |
Cloudflare DNS + CDN + WAF
        |
GKE Gateway API
(GKE controller → Google Cloud Layer 7 Load Balancer)
        |  TLS, routing, health checks
        |
PLATFORM KERNEL (NestJS)
  - Identity
  - Wallet / Billing
  - Entitlements
  - Notifications
  - Search Gateway
  - Media
  - Module Registry
  - Event Bus API
        |
Module Contract: Manifest + Events + Public API
        |
  Social | Quiz | Forum | Shop | Jobs | Stock Media | Blog | Tools
  (NestJS modules; Go/Python workers only after measured need)
        |
PORTS (interfaces)
  - SearchPort
  - StoragePort
  - QueuePort
  - PaymentPort
  - EmailPort
  - Optional Cache/AI/Analytics Ports (only when approved for use)
        |
CURRENT / SELECTED ADAPTERS
  - PostgreSQL full-text search (OpenSearch only later, if needed)
  - Google Cloud Storage
  - GCP Pub/Sub only when asynchronous events are required
  - Payment provider after country/legal eligibility checks
        |
DATA
  - Cloud SQL for PostgreSQL
  - pgvector / Redis / ClickHouse only after measured need
```

### Diagram scope note

The source lists Messenger alongside the product modules in Section 1, but the Section 5 monorepo module list does not define a separate Messenger module, while Sections 6–7 describe messaging/inbox as shared shell/platform capabilities. This document therefore does not invent a separate Messenger bounded context. Its final ownership boundary (Social module vs. shared messaging capability) remains an explicit architecture decision to settle before implementation.

## 4.1 NestJS module rules

- Each module owns its schema, for example social.* and commerce.*. Do not directly join another module's tables.
- Modules communicate through a public service interface or a domain event.
- Before extracting a module into a separate service, reassess its contract, data ownership, failure/retry behavior, and deployment boundary, and record the decision in an ADR. Changing deployment alone does not complete a service extraction.

## 4.2 Layering

Use the same basic structure in each module:

Controller → Service (Use Case) → Repository → Database

Add DTO/validation (Zod or class-validator) and domain events as appropriate.

## Source-version note

This translation was checked against the uploaded **Documentation v4.0 (1).pdf** (117 pages), whose internal title identifies it as **PROJECT_CONTEXT.md Version 4.2**. The filename and internal title differ. Exact technology versions and dated verification statements are reproduced as source claims; they are not represented here as independently re-verified current vendor facts.
