# Server and Runtime Specification

**Document ID:** INF-01  
**Version:** 1.0  
**Status:** Draft  
**Approval Status:** Not Approved  
**Owner:** Platform / Infrastructure  
**Last Updated:** 2026-12-12

**Related Documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md) · [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md) · [Technology Stack](../02-PROJECT-ARCHITECTURE/02-technology-stack.md) · [Infrastructure](../02-PROJECT-ARCHITECTURE/03-infrastructure.md) · [Backup and Disaster Recovery](06-backup-and-disaster-recovery.md)

---

## 1. Purpose

This document defines the application runtime architecture for the Unified Digital Ecosystem.

It specifies how the web application, core backend, background workloads, database connections, object storage integrations, and supporting runtime components are organized and operated.

The goal is to establish a dependable, maintainable, and horizontally scalable runtime without introducing unnecessary infrastructure or premature distributed-system complexity.

This document defines a target architecture. It does not claim that infrastructure has been provisioned, deployed, load-tested, or approved for production.

## 2. Runtime Design Principles

The runtime architecture must follow these principles:

1. **Modular Monolith First:** Run the initial backend as a logically modular application rather than deploying every business module independently.
2. **One Application Experience:** Web and PWA users access the platform through one consistent application shell.
3. **Clear Runtime Responsibilities:** Web rendering, API processing, background work, database persistence, and object storage must have distinct responsibilities.
4. **Stateless Application Workloads:** Application instances should avoid depending on local persistent state so they can be replaced or scaled horizontally.
5. **Authoritative Data:** PostgreSQL remains the source of truth for transactional and financial records.
6. **R2 Object Storage:** Use Cloudflare R2 as the intended primary object-storage service, accessed through its S3-compatible API.
7. **Evidence-Based Scaling:** Runtime scaling policies and resource limits must be derived from workload modelling and representative tests.
8. **Managed Complexity:** Prefer the simplest operational model that meets approved reliability, security, and performance requirements.
9. **Secure by Default:** Restrict database, storage, administrative, and internal service access.
10. **Replaceable Infrastructure:** Keep provider-specific integrations behind explicit interfaces where replacement is a realistic requirement.

## 3. Target Runtime Baseline

The initial runtime architecture is based on the following technology direction:

| Area | Target technology | Responsibility |
|---|---|---|
| Web application | Next.js + React + TypeScript | Web UI, routing, rendering, and PWA experience |
| Core backend | NestJS + TypeScript | APIs, platform capabilities, and business-module workflows |
| HTTP runtime | Fastify adapter for NestJS | HTTP request handling |
| Application architecture | Modular Monolith | Shared deployment with explicit domain boundaries |
| Workspace | Nx + pnpm | Monorepo orchestration and package management |
| Primary database | PostgreSQL | Authoritative transactional persistence |
| Database migration | Prisma + Prisma Migrate | Versioned schema changes, subject to the approved stack specification |
| Object storage | Cloudflare R2 | Uploaded files, media, documents, and generated assets |
| Object-storage interface | S3-compatible API | Provider-neutral storage integration |
| Edge delivery | Cloudflare, subject to infrastructure approval | DNS, CDN, WAF, and traffic protection |
| Background processing | NestJS worker when required | Asynchronous application workloads |
| Observability instrumentation | OpenTelemetry | Logs, metrics, and distributed tracing integration |

The exact hosting provider, compute product, deployment region, orchestration platform, resource sizing, and production topology remain subject to the Infrastructure specification and approved Architecture Decision Records.

The selected stack does not require every supporting technology to be deployed in the first release.

## 4. Runtime Components

### 4.1 Web Runtime

The web application uses Next.js with React and TypeScript.

Responsibilities include:

- Rendering public and authenticated pages.
- Serving the shared Application Shell.
- Providing responsive desktop and mobile interfaces.
- Supporting PWA capabilities where required.
- Integrating registered business-module routes.
- Calling backend APIs through approved contracts and generated API clients.
- Handling loading, error, and access-denied states.
- Supporting SEO for authorized public content.

Runtime requirements:

- Use a supported Node.js LTS release.
- Run production builds from reproducible, locked dependencies.
- Keep web application instances replaceable.
- Do not store authoritative user, session, transaction, or business state in local instance memory.
- Apply appropriate caching and rendering policies to public and private content.
- Do not expose private content through shared CDN caches.
- Enforce authorization through backend services.

The frontend must not directly connect to PostgreSQL, access private backend modules, or use object-storage credentials intended for server-side operations.

### 4.2 Core API Runtime

The core backend uses NestJS with TypeScript and Fastify.

It initially runs as a modular monolith.

Responsibilities include:

- Application-facing HTTP APIs.
- Platform Core workflows.
- Identity and authorization integration.
- Module Registry operations.
- Shared platform capabilities.
- Business-module application workflows.
- Data access through module-owned persistence boundaries.
- External provider integrations through approved adapters.
- Request validation and error handling.
- Background-work coordination where appropriate.

Runtime requirements:

- Keep module boundaries explicit.
- Prevent direct access to another module's private tables and internal domain logic.
- Use bounded database connection pools.
- Apply request-size limits, timeouts, and rate limits.
- Validate untrusted input at every API boundary.
- Use structured logs and request correlation identifiers.
- Implement graceful shutdown and readiness handling.
- Keep application instances stateless where practical.

A shared backend deployment does not mean business modules share unrestricted access to each other's data.

### 4.3 Background Worker Runtime

A separate worker process or deployment may be introduced when a distinct asynchronous workload requires it.

Potential workloads include:

- Email and notification delivery.
- Media processing.
- Scheduled operations.
- Report generation.
- Data exports.
- Approved AI or data-processing tasks.
- Other operations that should not block user-facing requests.

Initial policy:

- Do not deploy a dedicated worker merely because a worker entry point exists in the repository.
- Begin with the simplest reliable processing model.
- Use a transactional outbox or equivalent reliable publication mechanism when database changes must produce external events.
- Use a durable queue or managed broker only when workload requirements justify it.
- Keep job execution idempotent where possible.
- Define retry limits, backoff, timeouts, and failure handling.
- Avoid duplicate processing of financially significant operations.

A dedicated worker deployment must have a documented owner, workload, resource profile, retry policy, monitoring requirements, and operational acceptance criteria.

### 4.4 Specialized Service Runtime

Go/Gin and Python/FastAPI are included in the target technology strategy but are not mandatory initial runtime dependencies.

**Go services** may be introduced for workloads with measured throughput, concurrency, latency, or resource-efficiency requirements.

**Python services** may be introduced for approved AI/ML, recommendation, data-processing, or specialized automation workloads.

Before introducing either runtime independently, define:

- The bounded responsibility.
- Service ownership.
- API or event contracts.
- Authentication and authorization.
- Data ownership.
- Deployment and scaling requirements.
- Failure and recovery behaviour.
- Monitoring and alert ownership.
- Build, test, and security requirements.

A specialized service must not independently reimplement financial or business rules owned by another domain.

## 5. Application Deployment Model

### 5.1 Initial Deployment Strategy

The initial production topology should use the smallest operationally sound deployment that satisfies the approved requirements.

Expected application components:

```text
Users
  |
  v
Cloudflare Edge (if approved)
  |
  v
Application Entry / Load Balancing
  |
  +--------------------------+
  |                          |
  v                          v
Next.js Web              NestJS Core API
                             |
                    +--------+--------+
                    |        |        |
                    v        v        v
                 Modules  Workers  External Adapters
                    |
                    v
                PostgreSQL
                    |
                    +------ Cloudflare R2
                           (Object Storage)
```

This is a logical runtime view. It does not prescribe a specific number of servers, containers, nodes, or cloud products.

### 5.2 Hosting and Orchestration

The following decisions remain separate:

- Application hosting provider.
- Compute or container runtime.
- Container orchestration platform.
- PostgreSQL hosting provider.
- Object-storage provider.
- Edge and traffic-delivery provider.

Cloudflare R2 is the intended primary object storage. Selecting R2 does not automatically select Cloudflare as the compute or database provider.

Kubernetes is not a mandatory initial requirement. Adopt it only when deployment complexity, availability, workload isolation, scaling, and operational capability justify its additional cost.

A managed application runtime or simpler container-hosting model may be used if it satisfies the approved requirements.

### 5.3 Runtime Separation

Web, API, and background workloads may share an initial hosting environment where appropriate, but their responsibilities and operational behaviour must remain distinct.

Separate deployment boundaries should be introduced when there is a concrete need for:

- Independent scaling.
- Different resource requirements.
- Failure isolation.
- Independent release cycles.
- Security or network isolation.
- Different runtime environments.

Do not create additional deployments solely to mirror logical code modules.

## 6. Database Runtime

PostgreSQL is the authoritative transactional data store.

Runtime requirements:

- Keep database access private.
- Use authenticated application identities and least-privilege database accounts.
- Use bounded connection pools.
- Account for aggregate connections across all application instances and workers.
- Apply schema changes through reviewed, versioned migrations.
- Monitor connection usage, query latency, locks, storage, I/O, and database health.
- Use appropriate transaction boundaries.
- Protect financial records with database constraints and transactional consistency.
- Use exact numeric representations for monetary values.
- Prevent duplicate financial processing through idempotency and database-level safeguards.

### 6.1 Connection Management

Connection limits must be determined from the selected database provider's supported capacity and representative workload tests.

Application replicas must not independently consume an unlimited number of database connections.

Connection pooling may be used where appropriate, subject to compatibility and transaction requirements.

### 6.2 Database Scaling

Use an evidence-based progression:

1. Optimize queries, indexes, and data-access patterns.
2. Remove unnecessary database operations.
3. Control application connection usage.
4. Increase database capacity when measurements justify it.
5. Introduce read replicas where read patterns and consistency requirements permit.
6. Apply partitioning when table size and query patterns justify it.
7. Consider database separation or sharding only when measured bottlenecks require it.

Database topology and schema ownership belong to the Database Architecture specification.

## 7. Object Storage Runtime

Cloudflare R2 is the intended primary object-storage service.

It stores binary assets such as:

- User-uploaded images and documents.
- Social and publishing media.
- Learning resources.
- Product and marketplace media.
- Stock Media assets.
- Generated files and exports.
- Other approved application files.

### 7.1 Storage Integration

- Access R2 through its S3-compatible API.
- Use a maintained S3-compatible SDK.
- Keep provider-specific SDK usage inside the storage adapter.
- Keep storage configuration and credentials server-side.
- Use scoped credentials with least privilege.
- Keep private buckets and objects private by default.
- Use short-lived signed URLs or controlled application delivery where appropriate.
- Validate file size, type, ownership, and upload permissions.
- Do not trust client-provided filenames or MIME types.

### 7.2 Metadata and Ownership

The application database remains responsible for object metadata and business ownership.

It should retain the information required to identify and authorize an object, such as:

- Object identifier.
- Owning user, organization, or business resource.
- Storage key or reference.
- Media category and validated content type.
- File size and relevant checksum.
- Lifecycle and processing state.
- Visibility and access policy.
- Creation and deletion metadata.

The exact schema belongs in the Media and Storage specification.

### 7.3 Storage Security and Recovery

- Prevent public access to private user files and sensitive documents.
- Apply upload validation and appropriate malware/content inspection.
- Define retention, deletion, and lifecycle rules.
- Protect important original assets against accidental or malicious deletion.
- Evaluate independent backup or export for critical objects.
- Test object retrieval and restoration.
- Preserve the relationship between restored objects and database records.

Object-store durability or versioning alone must not be treated as a complete backup strategy.

Detailed recovery requirements belong in Backup and Disaster Recovery.

## 8. Edge and Network Runtime

Cloudflare is the proposed edge and delivery layer, subject to Infrastructure approval.

Potential responsibilities include:

- DNS.
- CDN delivery.
- Web Application Firewall.
- Traffic protection.
- Appropriate caching.
- Controlled origin access.

Runtime requirements:

- Use HTTPS for public application traffic.
- Keep PostgreSQL and internal service endpoints private.
- Restrict origin access to approved traffic paths.
- Configure appropriate request-size and rate limits.
- Prevent private or personalized responses from being cached publicly.
- Preserve secure client IP handling and trusted proxy configuration.
- Protect administrative and operational endpoints.

The exact ingress controller, load balancer, reverse proxy, network topology, and provider-specific configuration remain open until the Infrastructure decision is approved.

## 9. Runtime Scaling and Capacity

The long-term objective is to support up to 10 million concurrent users. This is a planning objective, not a verified runtime capacity or performance guarantee.

Capacity planning must model:

- Concurrent sessions.
- Request rates and peak traffic.
- Read/write ratios.
- API endpoint workloads.
- Feed and discovery traffic.
- Messaging and notification volume.
- Media upload and download traffic.
- Database transactions and connection usage.
- Background-job volume.
- Storage growth and network transfer.
- Regional latency and third-party service limits.

### 9.1 Application Scaling

Web and API workloads should be designed for horizontal scaling where the selected hosting platform supports it.

Scaling policies must be derived from:

- Representative load tests.
- CPU and memory behaviour.
- Request latency and error rates.
- Database connection pressure.
- Queue backlog and job age, where applicable.
- Approved service objectives.
- Budget and provider limits.

Do not establish arbitrary replica counts or CPU thresholds before collecting workload evidence.

### 9.2 Worker Scaling

Worker concurrency and replica limits must reflect the actual workload.

Scaling must not create uncontrolled retries, duplicate financial processing, or excessive pressure on PostgreSQL and external providers.

### 9.3 Database Scaling

Database scaling must be driven by measured query latency, CPU, I/O, connection wait, storage growth, and replication behaviour.

Do not assume that horizontally scaling application instances automatically increases database capacity.

## 10. Health, Startup, and Shutdown

Every production workload must define appropriate lifecycle behaviour.

Requirements:

- Startup configuration validation.
- Readiness checks before receiving traffic.
- Liveness checks where supported and meaningful.
- Dependency health monitoring.
- Graceful shutdown.
- Bounded request and job completion time.
- Safe handling of interrupted work.
- Recovery from transient dependency failures.

A health endpoint must not expose secrets, internal credentials, or sensitive infrastructure information.

Readiness and liveness checks must be designed to avoid unnecessary restart loops during temporary dependency outages.

## 11. Configuration and Secrets

Runtime configuration must be separated from application source code.

Requirements:

- Use separate configuration for development, testing, staging, and production.
- Keep secrets outside source control and container images.
- Use the selected provider's approved secret-management mechanism.
- Prefer workload identity or short-lived credentials where supported.
- Apply least privilege to application, database, storage, and deployment identities.
- Rotate credentials according to approved security policy.
- Validate required configuration during startup.
- Never log passwords, tokens, private keys, or sensitive user data.

`.env.example` may contain documented placeholders but must never contain real credentials.

The final secrets manager and identity federation approach depend on the approved hosting provider.

## 12. Observability and Runtime Operations

Production workloads must support consistent operational telemetry.

Use OpenTelemetry-compatible instrumentation across supported runtimes.

Required visibility includes:

- Request rate.
- Response latency.
- Error rate.
- CPU and memory usage.
- Database connection usage.
- Database query performance.
- Background-job throughput and failures.
- Object-storage operation failures.
- External provider latency and failures.
- Deployment and startup status.
- Security-relevant operational events.

Logs should be structured and include appropriate correlation identifiers.

Telemetry must not expose authentication tokens, private messages, financial secrets, or unnecessary personal information.

Monitoring products, alert thresholds, retention periods, and service objectives belong in the Monitoring and Observability specification.

## 13. Runtime Reliability and Failure Handling

The application must handle dependency failures without corrupting authoritative data.

Requirements:

- Apply bounded timeouts to external calls.
- Use controlled retries only for retry-safe operations.
- Prevent retry storms.
- Use idempotency for operations that may be repeated.
- Preserve durable state before relying on asynchronous delivery.
- Avoid holding database transactions open while waiting for external providers.
- Provide safe failure states for unavailable non-critical capabilities.
- Define operational recovery and escalation procedures.

Financial operations must preserve ledger integrity and must never be silently discarded or duplicated during runtime failures.

## 14. Technologies Not Required by Default

The following are not mandatory initial runtime dependencies:

| Technology | Adoption condition |
|---|---|
| Kubernetes | Measured orchestration, scaling, availability, or isolation requirements |
| Redis | Demonstrated caching, coordination, rate-limit, or ephemeral-state requirement |
| Kafka / NATS | Proven event throughput, replay, retention, or consumer-decoupling requirement |
| Dedicated search cluster | PostgreSQL search fails approved search requirements |
| Temporal | Workflow complexity exceeds simpler persisted state and worker processing |
| Go service | Measured workload justifies an independent Go runtime |
| Python service | Approved AI, ML, or data-processing use case requires it |
| Dedicated worker pool | A distinct workload requires independent resources or scaling |
| Additional cloud provider | Documented portability, recovery, compliance, or business requirement |

Every new dependency requires a clear use case, owner, cost and security review, operational plan, acceptance criteria, and approved architecture decision.

## 15. Production Readiness Requirements

Before production release, the runtime implementation must demonstrate:

- Reproducible application builds.
- Supported runtime versions.
- Secure environment separation.
- Private database access.
- Protected R2 access and validated upload handling.
- Controlled database connection usage.
- Health and readiness checks.
- Graceful shutdown.
- Structured logs and operational metrics.
- Tested deployment and rollback procedures.
- Backup and restore evidence.
- Representative load-test results.
- Provider quota and regional availability checks.
- Approved budget and operational ownership.
- Documented incident and recovery procedures.

A design specification alone does not establish production readiness.

## 16. Open Decisions

| Decision | Current position |
|---|---|
| Application hosting provider | Open |
| Compute/runtime hosting product | Open |
| Production region | Open |
| Container deployment strategy | To be evaluated |
| Kubernetes adoption | Not required by default |
| PostgreSQL hosting provider | Open |
| Primary object storage | Cloudflare R2 intended target |
| Edge/CDN provider | Cloudflare proposed |
| Worker deployment model | Workload-dependent |
| Runtime resource sizing | Requires representative load testing |
| Autoscaling thresholds | Requires workload evidence |
| Database connection limits | Depends on selected database capacity |
| Secrets manager | Depends on selected hosting provider |
| Monitoring products | Open |
| RPO and RTO | Not approved |
| Production service objectives | Not yet defined |
| Initial infrastructure budget | Not yet approved |

Material decisions must be recorded in the relevant specification or Architecture Decision Record.

## 17. Acceptance Criteria

This document is ready for approval when:

1. Web, API, and background runtime responsibilities are clearly defined.
2. The initial modular-monolith deployment model is documented.
3. Hosting and orchestration decisions are consistent with the Infrastructure specification.
4. PostgreSQL connection and data-integrity requirements are addressed.
5. Cloudflare R2 integration and security requirements are defined.
6. Runtime configuration and secret-management requirements are documented.
7. Health checks, graceful shutdown, and failure handling are specified.
8. Observability and operational ownership are assigned.
9. Capacity and scaling requirements are linked to measurable workload evidence.
10. Backup, restore, and production-readiness dependencies are documented.
11. Open provider and deployment decisions are recorded without unsupported assumptions.
12. Related documentation links and terminology are verified.

Approval of this document does not mean that the runtime has been deployed, production capacity has been demonstrated, or service objectives have been achieved.

## 18. Related Documents

- [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md)
- [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md)
- [Technology Stack](../02-PROJECT-ARCHITECTURE/02-technology-stack.md)
- [Infrastructure](../02-PROJECT-ARCHITECTURE/03-infrastructure.md)
- [Monorepo and Folder Tree](../02-PROJECT-ARCHITECTURE/04-monorepo-and-folder-tree.md)
- [Backend Architecture](../02-PROJECT-ARCHITECTURE/06-backend-architecture.md)
- [Media and Storage](../03-PLATFORM-CORE/06-media-and-storage.md)
- [Database Architecture](../05-DATA-AND-API/01-database-architecture.md)
- [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md)
- [Caching and Queues](02-caching-and-queues.md)
- [Networking and CDN](03-networking-and-cdn.md)
- [Deployment and CI/CD](04-deployment-and-ci-cd.md)
- [Monitoring and Observability](05-monitoring-and-observability.md)
- [Backup and Disaster Recovery](06-backup-and-disaster-recovery.md)

---

**Document status:** Draft — pending review and explicit approval.  
**Implementation status:** Not assessed by this specification.
