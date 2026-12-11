# Technology Stack

All entries are candidates, not approved commitments. Record an ADR for each significant choice.

| Area | Candidate | Decision criteria |
|---|---|---|
| Monorepo | Nx | Workspace value versus complexity |
| Web | Next.js App Router | SEO, PWA, team familiarity |
| API | NestJS / TypeScript | Modular API and maintainability |
| Finance compute | Go/Gin | Only if measured need warrants another runtime |
| AI services | Python/FastAPI | Only for isolated model workloads |
| Database | PostgreSQL | Relational integrity and transaction needs |
| Cache | Redis | Explicit cache consistency and use cases |
| Search | PostgreSQL initially; Elasticsearch/OpenSearch later | Add only when search needs justify it |
| Events | Database outbox initially; Kafka later if needed | Delivery, throughput and operations |
| Object storage | S3-compatible / MinIO | Durability, access, lifecycle and cost |
| UI | Tailwind, shadcn/ui, Framer Motion | Accessibility and bundle budgets |
| Edge | Cloudflare candidate | Current availability and pricing |
| Proxy/orchestration | Nginx; Kubernetes only if justified | Operational readiness |
| Observability | OpenTelemetry, Prometheus, Grafana, Sentry | Coverage and alert ownership |

Pin versions, review licenses/security, track end-of-life and document migration paths. Do not adopt technologies merely because large platforms use them.