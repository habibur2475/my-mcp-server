# 17–23. Runtime, API, Security, Performance, Testing, DevOps and i18n

## 17. Server and Runtime Architecture

### 17.1 Selected production baseline (Phase 0/1)
pnpm workspace + Turborepo monorepo; strict TypeScript; Next.js web/PWA; NestJS + Fastify modular monolith; Prisma + Prisma Migrate; PostgreSQL major 18 (GCP Cloud SQL); Cloudflare edge; GKE Standard regional Delhi (asia-south2) target; private Google Cloud Storage; managed Identity Platform; Terraform + GitHub Actions + Artifact Registry; OpenTelemetry → GCP managed Logging/Monitoring/Trace.

Redis/Memorystore, Go/Python services, pgvector, OpenSearch, Temporal, ClickHouse, Kafka/NATS, self-hosted analytics/observability, Argo CD, React Native and media vendors are not Phase 0/1 dependencies. Activation requires a use case, owner, measurable evidence, acceptance test, budget/security impact and ADR.

Before production, verify Delhi region/zone/quota availability, Cloud SQL version/tier, Cloudflare/GCP edge path, Dhaka RTT, data-transfer/cost and failover/restore load-test evidence. Provider SLAs are not application-capacity guarantees.

### 17.2 Edge and gateway
Selected production path: Cloudflare DNS/CDN/WAF → GKE Gateway API (GKE controller) → Google Cloud external Application Load Balancer → stateless Next.js/NestJS workloads. No separate Nginx/Envoy gateway in this path. Nginx is only for a separate single-VM prototype/fallback; it is not the selected production ingress. Use GKE-managed node images.

### 17.3 Workload placement
- Web/SSR: Node.js LTS container, Kubernetes Deployment, stateless; CDN for public/static assets.
- Core API: Node.js LTS container, separate Kubernetes Deployment, NestJS + Fastify modular monolith, horizontal pods and bounded DB pool.
- Async jobs: optional NestJS worker Deployment/pool only when a distinct background workload exists. PostgreSQL outbox first; Pub/Sub when decoupling is needed. Temporal/Go/Python only after measured complexity/performance need. Do not add KEDA as a dependency in the baseline.
- State/data: private GCP services separate from app nodes; Cloud SQL PostgreSQL (asia-south2, private IP, regional HA) + private Cloud Storage. Other services are deferred until workload/metrics justify them.

### 17.4 Autoscaling and guardrails
HPA replica bounds, CPU/custom metrics and node counts remain TBD until representative load tests, zone/quota checks and budget approval. Worker deployment does not exist until a distinct workload exists; derive its replica bounds and concurrency from load tests and worker SLO. Add Pub/Sub backlog/oldest-message-age metrics only when the approved worker SLO requires them, and set retry/concurrency caps and alerts from evidence. GKE Cluster Autoscaler adds nodes for unschedulable Pods; drain safely before scale-in and cap maximums by CPU quota/budget. Add a separate workload pool only when that workload is deployed. Cloud SQL resizing/read replicas require measured CPU, I/O, pool wait and replica lag; cap connections. No HPA applies to Cloud SQL.

### 17.5 Production guardrails

Every workload needs readiness checks, graceful shutdown and topology spread across eligible approved zones. Before production, verify Delhi region/zone/quota availability, Cloud SQL regional HA, the Cloudflare/GCP edge path, all-in GKE/VM/Cloud SQL/load-balancer/egress/observability cost, Dhaka RTT, representative load tests, failover and restore drills. The GKE regional control-plane SLA is a provider service-specific term, not an application uptime guarantee. No fixed total cost, application capacity or application SLO is assumed.

### 17.6 Official references recorded in the source
- GKE Gateway API: https://docs.cloud.google.com/kubernetes-engine/docs/concepts/gateway-api
- Kubernetes HPA: https://kubernetes.io/docs/concepts/workloads/autoscaling/horizontal-pod-autoscale/
- GKE Cluster Autoscaler: https://docs.cloud.google.com/kubernetes-engine/docs/how-to/cluster-autoscaler
- Pub/Sub: https://docs.cloud.google.com/pubsub/docs/overview
- Identity Platform: https://docs.cloud.google.com/identity-platform/docs
- Cloud Monitoring: https://docs.cloud.google.com/monitoring/docs/collect-metrics-overview
- GKE regional clusters: https://docs.cloud.google.com/kubernetes-engine/docs/concepts/regional-clusters
- Compute machine families and Delhi zones: https://docs.cloud.google.com/compute/docs/general-purpose-machines and https://docs.cloud.google.com/compute/docs/regions-zones
- GKE pricing/SLA: https://cloud.google.com/kubernetes-engine/pricing
- Ingress-NGINX retirement notice: https://kubernetes.io/blog/2025/11/11/ingress-nginx-retirement/
- Cloud SQL HA: https://docs.cloud.google.com/sql/docs/postgres/high-availability

### 17.7 Runtime versions, dependency pins and migration authority
The source records the following release-time baseline as verified on **09 Dec 2026**; these are dated source decisions, not permanent claims about the latest available versions:

- **Next.js:** exact source pin is **16.5.1**, with the patch version pinned in `pnpm-lock.yaml`. Recheck the official release and security advisories at release freeze. The source explicitly says not to use Canary/RC in production and requires an affected production deployment to be tested and upgraded to a patched 16.5.x release before production sign-off when a relevant security patch is released.
- **PostgreSQL on Cloud SQL:** selected major version is **18**. Capture the active provider-supported minor/maintenance version in the deployment inventory; Cloud SQL may apply minor maintenance updates. PostgreSQL 19 is not selected for Cloud SQL in this source baseline because the source's 03 Dec 2026 Cloud SQL support check did not list it. A future major-version change requires a compatibility, extension, migration, backup/restore and load-test ADR.
- **ORM and migration authority:** Prisma + Prisma Migrate is the single selected ORM/migration path. Review generated SQL. Do not introduce TypeORM or Atlas as a parallel migration path.
- **Other exact patches:** Prisma, React, NestJS, Node.js and pnpm compatible patch versions must be verified against official compatibility information during repository bootstrap and pinned in the lockfile. This document does not invent unverified patch numbers.
- **Container images:** pin base images by immutable digest and define a security-patch/upgrade policy with rollback testing in CI.
- **Release evidence:** record the verification date, official source, lockfile/container digest, compatibility test result and approving owner. Recheck at release freeze; a dated source pin is not a substitute for current security review.

### 17.8 Conditional technology activation
The source's conditional-only list remains gated: Redis/Memorystore, Pub/Sub broker (PostgreSQL outbox first), OpenSearch, ClickHouse, Temporal, pgvector, Go/Python services, separate worker pools and additional analytics/observability systems. A proposal must identify the concrete feature or measured bottleneck, owner, acceptance test, cost/security/privacy impact and ADR before activation. A package appearing in a future design discussion does not authorize adding it to Phase 0/1.

## 18. API Design
- REST with OpenAPI 3.1 at /api/v1/<module>/<resource>; realtime via WebSocket/SSE.
- Cursor-based pagination; consistent error shape: { code, message, details, traceId }.
- Versioning: /v1, /v2; breaking changes only in a new version.
- Shared Zod schemas for frontend/backend validation.
- Idempotency-Key header for Payment, Order and Apply operations.
- Rate limits by user/IP/endpoint.
- Internal service extraction is later: synchronous contract via HTTP/gRPC; asynchronous domain event via GCP Pub/Sub. Frontend communicates only with API Gateway.
- ETag, Cache-Control, Next.js Server Component Cache and TanStack Query stale-while-revalidate.

## 19. Security and Privacy
- OWASP Top 10 controls: input validation, parameterized queries, output encoding, CSRF/XSS protection, CSP and secure cookies (HttpOnly, SameSite).
- Credentials/MFA/refresh tokens remain in Google Cloud Identity Platform, never app DB. Secrets use GCP Secret Manager. Use GKE Workload Identity + GitHub OIDC federation (no long-lived keys), least-privilege IAM, TLS 1.3 in transit, AES-256 at rest and sensitive-field encryption (NID/bank information).
- WAF/DDoS protection, bot detection, Turnstile CAPTCHA and brute-force lockout.
- Uploads: type/size allowlist, virus scan and serve files from a separate domain.
- Payments: tokenization, webhook signature verification and minimized PCI-DSS scope.
- Privacy: consent, data minimization, access/export/correction/deletion and audit workflows according to counsel-approved market matrix. GDPR applicability is not assumed.
- Dependabot/Trivy, SAST/DAST, regular penetration testing and later bug bounty.

## 20. Performance and Reliability
- Frontend: Server Components, streaming, route-level code splitting, image optimization, font subsetting (including Bengali), virtualized lists, prefetch and service-worker cache.
- Backend: PostgreSQL query/pool tuning, batch/bulk queries, N+1 prevention, circuit breakers, retry with backoff and graceful degradation. Redis/cache/job queue only after profiling or a proven async use case; Pub/Sub when managed event bus is needed.
- Approved application SLO/load targets are TBD. Product + SRE must define user-journey target, region, percentile/window, error budget and load profile from user needs, Dhaka RTT and representative tests; record owner, evidence and approval before production.
- Backup/DR: PITR + encrypted snapshots/retention under approved service-specific RPO/RTO; restore/failover drills before production and on an approved cadence. No RPO/RTO values are assumed.

## 21. Testing and Code Quality
- Phase 0/1 test pyramid: TypeScript unit (Vitest/Jest) → integration (Testcontainers) → contract (OpenAPI/events/adapter fakes) → E2E (Playwright) → load (k6) → visual/accessibility checks. Go/Python test tools only after that service is approved.
- Proposed coverage gates: Core Logic ≥80%; Critical Flow (Payment, Auth, Order, Wallet) ≥95%.
- Pre-commit/CI: ESLint, Prettier, strict TypeScript, generated-client drift, migration lint, secret/dependency scan and Conventional Commits. Add language-specific linters only with an approved Go/Python service.
- Definition of Done: tests + documentation + accessibility check + performance budget + security review.

## 22. DevOps and Deployment
- Environments: Local (Docker Compose) → Dev → Staging → Production; Terraform Infrastructure as Code.
- GitHub Actions CI/CD: Lint → Test → Build → Scan → Deploy; Turborepo cache and affected-only build.
- Kubernetes deployment; Blue/Green or Canary, automatic rollback and HPA.
- OpenTelemetry → GCP Cloud Logging, Cloud Monitoring, Cloud Trace and Error Reporting. Start with managed GCP alerting. Self-hosted Loki/Prometheus/Grafana/Tempo or Sentry only if an operational gap is demonstrated.
- Low-cost prototype: Docker Compose + one VPS/managed PostgreSQL only for prototype or an explicitly accepted early-launch availability risk. Production target remains GKE Standard regional (Delhi) + private Cloud SQL regional HA.

## 23. International Release and Localization
- Source language is English: UI text, errors, email, docs and API messages are authored in English. No hard-coded UI text; use translation keys such as t('key').
- ICU Message Format for plural/gender; next-intl + translation management (Crowdin/Lokalise); lazy-load locale files. First English, later Bangla, Hindi, Arabic (RTL), Spanish, Portuguese, Indonesian and French.
- User content has a lang field; Feed/Search support language filters and optional AI auto-translation.
- Base/settlement currency remains TBD until launch market, merchant entity, provider settlement and accounting review. Ledger is currency-separated; FX policy/effective rate requires explicit approval. Tax, invoice and withholding rules require counsel/accountant review.
- Payment provider selection follows launch-market eligibility, merchant entity, payout coverage, fees and local compliance. Do not store card data on platform servers.
- Do not assume foreign or Bangladesh law applies automatically. Counsel documents target-country applicability for age, consent, notice/takedown, privacy, retention and residency.
- Use Cloudflare edge/CDN. Multi-region data replicas require residency, RTT, failover and cost evidence plus ADR. Date/time/number formats follow user locale.
