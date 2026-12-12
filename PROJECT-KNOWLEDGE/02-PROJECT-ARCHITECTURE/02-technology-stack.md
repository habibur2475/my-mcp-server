# Technology Stack Specification

**Document Status:** Draft  
**Approval Status:** Not Approved  
**Version:** 1.0  
**Owner:** To Be Assigned  
**Last Updated:** 2026-12-12

**Related Documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md) · [Requirements](../01-PROJECT-FOUNDATION/03-requirements.md) · [System Architecture](01-system-architecture.md) · [Infrastructure](03-infrastructure.md) · [Monorepo and Folder Tree](04-monorepo-and-folder-tree.md) · [Frontend Architecture](05-frontend-architecture.md) · [Backend Architecture](06-backend-architecture.md) · [Scalability and Capacity](09-scalability-and-capacity.md)

---

## 1. Purpose

This document defines the proposed technology stack for building and operating the unified digital ecosystem. It identifies the primary languages, frameworks, data technologies, development tools, and selection principles.

The stack is a target architecture and a controlled implementation direction. It is not a claim that every component must be deployed on the first day, nor does it establish that the system has already achieved its long-term capacity objectives.

Detailed infrastructure topology, exact folder layout, API conventions, database schemas, and deployment procedures belong in their respective specifications.

## 2. Technology Selection Principles

Technology decisions must follow these principles:

1. **Fit the workload:** Select a technology for a demonstrated responsibility, not popularity alone.
2. **Keep the system understandable:** Prefer a small, coherent set of technologies and avoid unnecessary duplication.
3. **Use each language deliberately:** TypeScript, Go, and Python have distinct responsibilities and must not become competing implementations of the same domain logic.
4. **Preserve modular boundaries:** Technology boundaries must not weaken business-module ownership or create direct cross-module data access.
5. **Start with controlled complexity:** Use a modular monolith first and extract independently deployed services only when evidence justifies them.
6. **Keep data authoritative:** PostgreSQL transactions and explicit domain rules—not a programming language or framework—provide financial and business correctness.
7. **Automate verification:** Every language and service must have reproducible builds, tests, linting, security checks, and CI quality gates.
8. **Avoid premature infrastructure:** Add caches, brokers, search clusters, workflow engines, and specialized databases only when measurable requirements justify their operational cost.
9. **Prefer supported, maintainable releases:** Pin versions, use supported release lines, review upgrades, and avoid unmaintained dependencies.
10. **Measure before optimizing:** Performance claims require representative benchmarks and workload tests.

## 3. Target Stack at a Glance

| Area | Primary technology | Intended responsibility |
|---|---|---|
| Web application | Next.js + React + TypeScript | Responsive web application, routing, rendering, and application shell |
| UI styling | Tailwind CSS | Utility-based styling and design implementation |
| UI components | shadcn/ui with accessible primitives | Reusable interface components |
| UI motion | Framer Motion | Purposeful interface transitions and motion |
| Core backend | TypeScript + NestJS | Core API, application orchestration, platform capabilities, and initial business modules |
| Performance-oriented backend | Go (Golang) + Gin | Independently justified high-throughput, concurrency-sensitive, or resource-efficient services |
| AI and data services | Python + FastAPI | AI/ML integration, recommendations, data processing, and specialized automation APIs |
| Primary database | PostgreSQL | Authoritative relational and transactional data |
| Cache / ephemeral state | Redis, only when justified | Caching, rate-limit counters, ephemeral coordination, and selected short-lived state |
| Object storage | S3-compatible object storage | User uploads, media, documents, and generated assets |
| Monorepo | Nx + pnpm | Workspace orchestration, task execution, dependency graph, and TypeScript package management |
| API contracts | OpenAPI | Language-neutral HTTP API contracts and client generation |
| Testing | Jest or Vitest, Go testing, pytest, and Playwright | Unit, integration, contract, end-to-end, and service tests |
| Observability | OpenTelemetry-compatible instrumentation | Correlated traces, metrics, and logs across runtimes |
| Edge and delivery | Cloudflare with an appropriate origin/reverse proxy | DNS, CDN, edge protection, and traffic delivery |
| CI/CD | GitHub Actions or an equivalent CI platform | Automated validation, builds, security checks, and controlled releases |

Specific versions and provider choices must be pinned in implementation configuration and reviewed when this document is approved.

## 4. Polyglot Backend Strategy

The backend target architecture deliberately includes three languages:

- **TypeScript with NestJS** for the core application backend.
- **Go (Golang) with Gin** for selected performance-sensitive services.
- **Python with FastAPI** for AI, machine-learning, data-processing, and automation services.

These are complementary tools, not three interchangeable backend stacks. Each service or module must have one clearly assigned implementation owner. The same business rule must not be independently reimplemented in multiple languages.

### 4.1 TypeScript + NestJS — Core Backend

NestJS is the primary backend framework for the initial core application.

Use it for:

- API gateway and application-facing backend endpoints.
- Authentication integration and session-related application workflows.
- Authorization policy integration and resource-scope checks.
- Platform Core capabilities.
- Initial business-module application services.
- Request validation, API composition, and orchestration.
- Integration with PostgreSQL and external providers.
- Background application workflows where the workload is appropriate.

NestJS modules must preserve domain ownership and explicit dependency boundaries. The core backend must not become a central location for unrelated module business logic.

### 4.2 Go (Golang) + Gin — Performance-Oriented Services

Go is a first-class language in the target architecture. Gin is the proposed HTTP framework for Go services where a lightweight HTTP routing layer is suitable.

Potential responsibilities include:

- High-throughput APIs with demonstrated performance requirements.
- Concurrency-heavy workloads and network services.
- Resource-efficient workers and processing services.
- Isolated services whose measured latency, throughput, memory, or CPU profile justifies Go.
- Specialized infrastructure-facing adapters where Go provides a clear operational benefit.

Go must not be introduced solely because it is described as fast. A Go service requires a defined domain responsibility, service contract, ownership, tests, deployment model, and operational justification.

Go is not automatically the owner of financial calculations. Financial correctness depends on precise numeric representation, database constraints, transaction design, idempotency, ledger invariants, authorization, and reconciliation. Any Go financial component must follow the same Finance and Economy contracts and must not bypass the authoritative ledger.

### 4.3 Python + FastAPI — AI and Data Services

Python is a first-class language in the target architecture. FastAPI is the proposed framework for Python HTTP services.

Potential responsibilities include:

- AI and machine-learning integrations.
- Recommendation and ranking experiments or services.
- Data preparation, processing, and analytical jobs.
- Intelligent automation and model-backed workflows.
- Specialized document, text, or media processing when appropriate.
- Internal inference or model-serving APIs.

Python services must expose validated, versioned contracts and must not become an unbounded place for business rules owned by TypeScript or Go modules.

Model access, external AI provider credentials, sensitive user data, and generated outputs require explicit security, privacy, cost, and abuse controls. AI output must not bypass authorization or directly mutate authoritative financial records.

### 4.4 Language Responsibility Matrix

| Concern | TypeScript / NestJS | Go / Gin | Python / FastAPI |
|---|---|---|---|
| Core application API | Primary | Only where extracted and justified | Specialized APIs only |
| Platform Core workflows | Primary | Selected isolated services | AI/data-related capabilities |
| Standard business workflows | Primary initially | Only with an explicit service boundary | Not a default owner |
| High-concurrency specialized processing | Where appropriate | Preferred candidate after measurement | Workload-dependent |
| AI/ML and model integration | Provider orchestration where suitable | Not the default | Primary |
| Data preparation and model pipelines | Application coordination | Selected processing workers | Primary |
| Financial ledger ownership | Finance domain contracts and application workflows | May implement a bounded service under Finance contracts | No independent ledger authority |
| Shared API contracts | OpenAPI | OpenAPI | OpenAPI |

This matrix describes default responsibility, not a rule that a language is technically incapable of other work. Exceptions require an explicit architecture decision.

## 5. Adoption and Deployment Strategy

Including a language in the target stack does not require deploying a separate service for every capability immediately.

### Phase 1 — Core Foundation

- Establish the Nx workspace and TypeScript/NestJS core backend.
- Establish the Next.js frontend and shared application contracts.
- Establish PostgreSQL as the primary transactional database.
- Define the Go and Python workspace conventions, toolchains, build checks, and service templates.
- Add Go or Python runtime components only when a concrete first use case is approved.

### Phase 2 — First Specialized Services

- Introduce a Go service when a measured workload or operational requirement justifies a separate runtime.
- Introduce a Python service for an approved AI, ML, recommendation, or data-processing capability.
- Define service ownership, API contracts, authentication, deployment, monitoring, and failure handling before production use.

### Phase 3 — Evidence-Based Expansion

- Scale or extract additional services only when profiling, load tests, reliability needs, team ownership, or release independence justify the change.
- Reassess service boundaries as real workload and operational evidence becomes available.
- Avoid converting every module into a microservice by default.

The initial modular monolith remains the architectural starting point. A specialized Go or Python service is an intentional, bounded exception—not a reason to distribute the whole application prematurely.

## 6. Frontend Stack

### 6.1 Next.js and React

Use Next.js with React and TypeScript for the unified web application.

The frontend architecture should support:

- Responsive desktop and mobile layouts.
- Progressive Web App capabilities where justified.
- Shared application shell and metadata-driven module navigation.
- Route-level loading, error, and access states.
- Appropriate server/client component boundaries.
- Accessible forms and interactive components.
- SEO for public, indexable content.
- Secure handling of authenticated and private content.

The frontend must not be treated as the authority for permissions, pricing, financial state, or business validation.

### 6.2 Styling and Components

- Tailwind CSS provides the styling foundation.
- shadcn/ui provides reusable component patterns built on accessible primitives.
- Framer Motion is used selectively for meaningful motion and transitions.

Components must preserve accessibility, responsive behavior, keyboard support, and consistent design tokens. Avoid unnecessary animation and duplicated component systems.

## 7. API and Service Communication

### 7.1 HTTP APIs and OpenAPI

Use HTTP APIs with OpenAPI contracts as the default cross-language integration method.

Contracts should define:

- Request and response schemas.
- Authentication and authorization expectations.
- Validation and error formats.
- Versioning and compatibility policy.
- Pagination and filtering conventions.
- Idempotency requirements for retryable operations.
- Rate limits and abuse controls.
- Correlation identifiers and observability requirements.

OpenAPI specifications should be the shared contract source for TypeScript, Go, and Python consumers where practical. Generated clients must be reproducible and reviewed as part of the build.

### 7.2 Synchronous and Asynchronous Communication

Use synchronous HTTP for operations that need an immediate response and have a clear request/response contract.

Use asynchronous messaging or background jobs only where workload and reliability requirements justify them. Important transactional events must use a transactional outbox or an equivalent consistency pattern where required.

Do not add gRPC, a message broker, or a workflow engine by default. Introduce them only through a documented decision with measurable benefits and operational ownership.

### 7.3 Service Security

Every service-to-service request must use authenticated service identity, least-privilege authorization, validated input, and protected transport. Internal network access alone is not authorization.

Secrets must be injected through an approved secret-management mechanism. They must not be stored in source code, container images, logs, or ordinary configuration files.

## 8. Data and Persistence Technologies

### 8.1 PostgreSQL

PostgreSQL is the primary relational database and authoritative transactional store.

Use it for:

- User and organization records within their ownership boundaries.
- Business-module transactional data.
- Orders, contracts, applications, enrollments, and other domain records.
- Financial transactions and the double-entry ledger.
- Constraints, indexes, migrations, and transactional consistency.

The system may begin with a shared PostgreSQL deployment, but module ownership must remain explicit. A module must not directly access another module's private tables.

Partitioning, sharding, replicas, connection pooling, and other advanced database patterns must be introduced based on measured workload and a dedicated database architecture specification.

### 8.2 Financial Data Integrity

Financial amounts must use an exact decimal or integer-minor-unit representation appropriate to the currency and accounting rules. Binary floating-point values must not be used for authoritative monetary calculations.

All financial postings must preserve ledger balancing, transaction atomicity, idempotency, auditability, authorization, and reconciliation. Application caches and analytics projections are not authoritative financial balances.

### 8.3 Redis

Redis is conditional, not a mandatory first-release dependency.

Potential uses include caching, short-lived counters, rate limiting, ephemeral coordination, and selected queue or session-related workloads. Each use must define eviction, expiration, failure behavior, data sensitivity, and consistency expectations.

Redis must not become the sole source of truth for durable business or financial records.

### 8.4 Object Storage

Use S3-compatible object storage for uploads, images, video, documents, generated assets, and other binary content.

The storage design must include access controls, signed access where appropriate, file validation, malware/content scanning where required, lifecycle policies, backup or replication strategy, and CDN delivery rules. Object metadata and business ownership remain controlled by the responsible module.

## 9. Monorepo and Package Management

Nx is the proposed monorepo orchestration layer, with pnpm for JavaScript/TypeScript package management.

The workspace should provide:

- Clear application and library boundaries.
- Explicit project dependencies.
- Reusable build, test, lint, and type-check targets.
- Affected-project execution where supported.
- Consistent CI workflows.
- Dependency and ownership visibility.

Nx and pnpm do not automatically manage every Go and Python workflow in the same way they manage JavaScript packages. Go modules and Python environments must retain their native dependency and build conventions. Integrate their commands through maintained Nx plugins or explicit, reproducible task executors/scripts, and verify caching inputs and outputs before enabling task caching.

Do not force Go or Python dependencies into the JavaScript package manager.

The detailed repository tree, workspace configuration, and cross-language task orchestration belong in [Monorepo and Folder Tree](04-monorepo-and-folder-tree.md).

## 10. Testing and Quality Tooling

Each language must have native tests and shared CI expectations.

| Area | Proposed tools | Required coverage |
|---|---|---|
| TypeScript unit/integration | Jest or Vitest | Domain rules, application services, adapters, and API behavior |
| Go tests | Go standard testing package | Package behavior, concurrency-sensitive logic, handlers, and integration boundaries |
| Python tests | pytest | Domain logic, API endpoints, data processing, and model/service adapters |
| Browser end-to-end | Playwright | Critical user journeys and cross-module workflows |
| API contracts | OpenAPI validation and contract tests | Compatibility, schemas, errors, and service boundaries |
| Static analysis | Language-native linters and analyzers | Defects, unsafe patterns, style, and maintainability |
| Dependency security | Automated dependency and vulnerability scanning | Known vulnerable dependencies and license policy |
| Code quality | CI quality gates | Formatting, linting, tests, type checks, build, and security checks |

A change must not pass merely because one language's tests succeed. CI must run the relevant checks for every affected project and enforce required gates before merge.

## 11. Observability and Operations

Use OpenTelemetry-compatible instrumentation across TypeScript, Go, and Python services so distributed traces and service telemetry can be correlated.

The operational stack should support:

- Structured application logs.
- Service and infrastructure metrics.
- Distributed tracing where cross-service flows require it.
- Error and exception monitoring.
- Health and readiness checks.
- Background-job visibility.
- Database and external-provider monitoring.
- Security and administrative audit events.

Prometheus and Grafana are candidate metrics and dashboard tools; final selection and deployment belong in the Infrastructure and Monitoring specifications. Avoid duplicating telemetry pipelines without a clear operational need.

Telemetry must not expose secrets, authentication tokens, private messages, or unnecessary personal and financial data.

## 12. Infrastructure and Delivery

The target deployment environment must support secure application hosting, controlled service-to-service communication, database operations, object storage, backups, observability, and automated releases.

Cloud provider and topology decisions belong in the Infrastructure specification. Cloudflare is the proposed edge and delivery layer, subject to final security, availability, and cost review.

Containerization may be used for reproducible service packaging. Kubernetes is not a mandatory starting dependency; introduce an orchestrator only when deployment scale, service count, resilience, and operational capability justify it.

CI/CD must provide reproducible builds, automated tests, dependency checks, artifact provenance where practical, environment separation, controlled secrets, release approvals where required, and rollback procedures.

## 13. Technologies Not Adopted by Default

The following technologies are not mandatory components of the initial stack:

| Technology/category | Adoption condition |
|---|---|
| Kafka, NATS, or another message broker | Demonstrated event throughput, durability, fan-out, or independent-consumer requirements |
| OpenSearch / Elasticsearch | PostgreSQL search is insufficient for measured search and discovery requirements |
| ClickHouse or another analytical database | Analytics workload requires a separate analytical store |
| Kubernetes | Service orchestration and operational requirements justify its complexity |
| Temporal or another workflow engine | Long-running workflow complexity exceeds simpler persisted state and job processing |
| pgvector or a dedicated vector database | A validated semantic retrieval or embedding use case requires it |
| Additional programming languages | A specific workload, integration, or team capability justifies the additional ecosystem |
| Separate microservices for every module | Independent scaling, availability, security, or deployment requirements are demonstrated |

A technology must have an owner, a concrete use case, operational costs, security review, failure model, and acceptance criteria before adoption.

## 14. Security and Dependency Management

All stack components must follow secure development and operations practices:

- Pin direct dependencies and maintain reproducible lockfiles or native dependency checksums.
- Review transitive dependencies and known vulnerabilities.
- Keep runtime and framework versions on supported release lines.
- Separate development, test, staging, and production configuration.
- Store secrets outside source control and build artifacts.
- Validate untrusted input at every service boundary.
- Enforce authorization in backend services.
- Apply least privilege to database accounts, service identities, CI tokens, and operators.
- Protect sensitive data in transit, at rest, logs, backups, and analytics.
- Review dependency licenses and third-party service terms.
- Establish a patch and upgrade process.

Security controls must be consistent across TypeScript, Go, and Python rather than relying on the language or framework to provide complete security automatically.

## 15. Performance and Capacity Validation

The long-term capacity objective is up to 10 million concurrent users. This remains a planning objective, not a verified capability or guarantee.

Technology selection alone cannot establish that capacity. Validation must include:

- A realistic workload model and user behavior assumptions.
- Representative data volumes and access patterns.
- Frontend performance budgets and network measurements.
- API throughput, latency, and error-rate measurements.
- Database query, connection, and transaction testing.
- Background processing and queue behavior.
- Media delivery and storage performance.
- Failure, recovery, and endurance testing.
- Cost modelling at expected and peak workloads.

Go, Python, and TypeScript must each be benchmarked against the actual workload they are assigned. Do not select or rewrite a service based on generic language speed claims.

Detailed targets, workload profiles, bottleneck thresholds, and test methodology belong in [Scalability and Capacity](09-scalability-and-capacity.md).

## 16. Architecture Governance and Change Control

The technology stack is a controlled project decision, not an unrestricted list of available tools.

A proposed addition, replacement, or major version change must document:

1. The problem and workload it addresses.
2. Why the existing stack is insufficient.
3. The proposed technology and alternatives considered.
4. Security, privacy, licensing, and compliance implications.
5. Operational ownership and required skills.
6. Integration, data, and migration impact.
7. Performance and cost evidence where applicable.
8. Failure modes, rollback, and exit strategy.
9. Tests and measurable acceptance criteria.

Record material decisions in Architecture Decision Records when that process is established. Update this document and dependent specifications when an approved decision changes the stack.

## 17. Decisions and Open Questions

The following items require review or later project-specific decisions:

- Exact supported versions for all runtimes, frameworks, and tooling.
- Final cloud provider, regions, hosting model, and infrastructure topology.
- Exact first Go service and its business/operational owner.
- Exact first Python service and its AI/data scope.
- Nx integration approach for Go and Python tasks.
- API authentication and service identity implementation details.
- Message broker and background job technology, if required.
- Redis adoption and the specific workloads it will serve.
- Search and analytics technology based on measured requirements.
- CI/CD provider configuration, deployment environments, and release controls.
- Observability backend, retention, and alerting thresholds.
- Budget, staffing, support, and operational readiness.

These open questions do not remove Go or Python from the target architecture. They determine when and how their services are introduced and operated.

## 18. Acceptance Criteria

This specification is ready for approval when:

- TypeScript/NestJS, Go/Gin, and Python/FastAPI responsibilities are clearly defined.
- No language is treated as a substitute for domain ownership or sound data design.
- The modular-monolith-first approach remains intact.
- Cross-language communication uses explicit, versioned contracts.
- PostgreSQL remains the authoritative transactional store.
- Financial correctness requirements are independent of programming language.
- Nx and pnpm responsibilities are distinguished from native Go and Python tooling.
- Testing, security, observability, deployment, and capacity validation cover all three backend runtimes.
- Conditional technologies have evidence-based adoption criteria.
- Open decisions are visible and not presented as finalized choices.

## 19. Related Specifications

- [System Architecture](01-system-architecture.md)
- [Infrastructure](03-infrastructure.md)
- [Monorepo and Folder Tree](04-monorepo-and-folder-tree.md)
- [Frontend Architecture](05-frontend-architecture.md)
- [Backend Architecture](06-backend-architecture.md)
- [Database Architecture](../05-DATA-AND-API/01-database-architecture.md)
- [API Standards and Contracts](../05-DATA-AND-API/05-api-standards-and-contracts.md)
- [Testing Strategy](../09-ENGINEERING-STANDARDS/05-testing-strategy.md)
- [Code Quality and Security Gates](../09-ENGINEERING-STANDARDS/06-code-quality-and-security-gates.md)
- [Scalability and Capacity](09-scalability-and-capacity.md)

---

**Core principle:** Use TypeScript/NestJS for the core application backend, Go/Gin for justified performance-oriented services, and Python/FastAPI for AI and data-oriented services. Keep the architecture modular, the contracts explicit, the data authoritative, and every technology accountable to a real requirement.
