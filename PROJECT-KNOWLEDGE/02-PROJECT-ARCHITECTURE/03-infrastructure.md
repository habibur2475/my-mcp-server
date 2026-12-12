# Infrastructure Specification

**Version:** 1.0  
**Status:** Draft  
**Approval Status:** Not Approved  
**Document Type:** Architecture Specification

## 1. Purpose and Scope

This document defines the proposed infrastructure direction for the Unified Digital Ecosystem: environments, network and runtime topology, data services, deployment, security, observability, resilience, recovery, scaling, and cost governance.

It is a target design, not evidence that infrastructure has been purchased, provisioned, deployed, load-tested, or approved. Detailed application, database, security, and release requirements remain in their owning specifications.

## 2. Infrastructure Principles

1. Start with the smallest operationally sound deployment that supports the modular-monolith architecture.
2. Add infrastructure components only when a documented workload or operational requirement justifies them.
3. Prefer managed services when their reliability, security, cost, and portability trade-offs are acceptable.
4. Keep databases, internal services, management endpoints, and private files inaccessible from the public internet by default.
5. Separate production from development, testing, and staging credentials and data.
6. Automate repeatable infrastructure and deployment changes where practical.
7. Instrument every production runtime and test recovery procedures.
8. Treat capacity objectives as hypotheses until workload modelling and representative tests validate them.

## 3. Provider Position

No cloud provider or hosting vendor is approved by this document.

- Google Cloud Platform (GCP) is a candidate for evaluation, not a confirmed selection.
- Cloudflare is proposed for DNS, edge delivery, CDN, and traffic protection, subject to technical, security, and cost evaluation.
- Cloudflare R2 is the proposed primary object-storage service, using its S3-compatible API to preserve SDK and provider portability. This is a proposal, not an approved procurement or deployment decision.
- Keep application hosting and PostgreSQL hosting as separate provider decisions; selecting R2 does not select Cloudflare as the application cloud provider.
- Terraform is a candidate for Infrastructure as Code, not a mandated selection.

Provider selection must evaluate regional availability, data residency and legal requirements, service maturity, security controls, support, portability, pricing, and the team's ability to operate the platform. Record material decisions in Architecture Decision Records (ADRs).

## 4. Logical Topology

```text
Users / External Clients
          |
          v
DNS / Edge / CDN / Traffic Protection
          |
          v
Load Balancer / Ingress / Reverse Proxy
          |
          +----------------------+----------------------+
          |                      |                      |
          v                      v                      v
    Next.js Web             NestJS Core API       Approved Services
                                                   Go / Gin
                                                   Python / FastAPI
          |                      |                      |
          +----------------------+----------------------+
                                 |
                      Private Application Network
                                 |
             +-------------------+-------------------+
             |                   |                   |
             v                   v                   v
        PostgreSQL         Object Storage       Supporting Services
        (system of          (files/media)       (cache, workers,
         record)                                  broker if needed)
             |
             v
       Backup / Recovery

All production runtimes and dependencies
                 |
                 v
       Central Logs / Metrics / Traces / Alerts
```

This is a logical view, not a required mapping to individual virtual machines, containers, subnets, or cloud products. Compatible runtimes may initially share a deployment boundary while retaining clear code and data ownership.

## 5. Environments

| Environment | Purpose | Required separation |
|---|---|---|
| Local Development | Individual development and debugging | Local configuration; synthetic or sanitized data |
| Development | Shared integration | Non-production credentials and data |
| Testing / CI | Automated checks | Isolated or ephemeral test data |
| Staging | Production-like release verification | Separate credentials; controlled data |
| Production | Real users and business operations | Strict access, monitoring, backups, and change control |

Requirements:

- Never reuse production secrets in lower environments.
- Do not copy production personal or financial data into lower environments unless a documented, lawful, approved sanitization process exists.
- Keep environment-specific configuration outside source code.
- Restrict production access to authorized people and automation identities.
- Identify the environment in dashboards, deployment logs, and alerts.

## 6. Compute and Runtime

### 6.1 Initial deployment

The initial topology should use the fewest independently operated components that satisfy the requirements. The expected baseline is:

- Next.js web application.
- NestJS core API and modular-monolith backend.
- PostgreSQL.
- Object storage for uploaded files and media.
- Background worker(s) when asynchronous workloads require them.
- Selected edge and traffic-protection services.

The actual hosting products and topology remain open pending provider evaluation and workload analysis.

### 6.2 Go and Python runtimes

Go/Gin and Python/FastAPI remain part of the target technology architecture. Deploy them as independently operated services when their defined use cases and service boundaries justify it:

- Go for approved performance-sensitive or concurrency-oriented service workloads.
- Python for approved AI/ML, recommendation, data-processing, or automation workloads.

Do not create a separate service merely because a language is listed in the technology stack. Before independent deployment, define ownership, API contracts, service authentication, health checks, resource limits, deployment, and observability.

### 6.3 Containers and orchestration

Use containers when they improve build/runtime consistency and deployment repeatability. Kubernetes is not a mandatory starting requirement. Prefer a simpler managed runtime or deployment model when it satisfies availability, scaling, security, and operational needs. Adopt Kubernetes only when measured requirements justify its operational cost.

Each deployed service must define a reproducible artifact, configuration and secret injection, health/readiness behaviour, resource limits where supported, graceful shutdown, and a rollback or recovery procedure.

## 7. Networking and Traffic Boundaries

Use a layered network design appropriate to the selected provider:

1. Public edge: DNS, TLS, CDN, and traffic protection.
2. Ingress: load balancing, routing, request limits, and controlled application entry.
3. Application: web, API, and approved service runtimes.
4. Data: private database and internal data services.
5. Storage: restricted object-storage access using scoped identities and policies.
6. Operations: restricted administrative, monitoring, and deployment access.

Mandatory controls:

- Do not expose PostgreSQL or internal service ports directly to the public internet.
- Encrypt traffic in transit using current supported TLS configurations.
- Restrict ingress and egress according to service needs.
- Use authenticated service-to-service communication where required by the threat model.
- Apply appropriate rate and request-size limits.
- Protect management interfaces with strong authentication and restricted access.
- Record security-relevant access events without logging secrets or unnecessary personal data.

Exact subnets, firewall rules, ports, and provider-specific resources belong in deployment implementation and security specifications.

## 8. Data Infrastructure

### 8.1 PostgreSQL

PostgreSQL is the authoritative transactional data store in the target architecture.

Requirements:

- Prefer managed PostgreSQL if the selected provider meets security, availability, backup, performance, and cost requirements.
- Keep database access private and restricted to approved application identities.
- Use connection pooling where appropriate and control aggregate connections across application instances.
- Monitor connections, query latency, locks, storage, replication health, and backup status.
- Use automated backups and point-in-time recovery when supported and justified.
- Encrypt data at rest and connections in transit according to approved security requirements.
- Apply schema changes through reviewed, versioned migrations.
- Test restore procedures.

Scale in a measured order: query/index optimization, connection management, vertical capacity, read replicas where appropriate, partitioning, and sharding only when evidence justifies the added complexity.

The financial ledger remains the authoritative financial record. Caches, search indexes, analytics stores, and derived balances must not become independent sources of truth.

### 8.2 Object storage

Use durable object storage for uploads, generated media, documents, and other binary assets. Cloudflare R2 is the proposed primary service for the initial design because it provides an S3-compatible API, a monthly free allowance, and no internet-egress charges. Recheck current pricing and service terms before provisioning; prices and free-tier terms can change.

- Access R2 through its S3-compatible API and standard SDKs so the application is not tightly coupled to provider-specific interfaces.
- Keep application hosting, PostgreSQL hosting, and object storage as separate decisions; R2 is not a replacement for compute, database, or full-cloud hosting.
- Store file metadata, ownership, permissions, lifecycle state, and references in the application database.
- Keep large binary payloads in object storage rather than PostgreSQL by default.
- Use private buckets/containers by default.
- Authorize access through the application or short-lived signed URLs where appropriate.
- Validate file type, size, and upload policy; never trust client-provided MIME types or filenames.
- Apply malware scanning or content inspection where file type and risk require it.
- Define retention, lifecycle, deletion, and backup policies.
- Do not treat object-store durability or versioning as a complete backup strategy. Protect critical objects and configuration with a separately controlled backup/recovery plan; evaluate a second provider only when recovery requirements and budget justify it.
- Use CDN delivery only where access and cache rules permit.
- Prevent public access to private user files and sensitive documents.

### 8.3 Redis and caching

Redis is conditional, not a mandatory first-release dependency. Introduce it only for a demonstrated need such as distributed caching, short-lived coordination, rate limiting, or carefully designed ephemeral state.

- The database remains the source of truth for durable business records.
- Define cache keys, TTLs, invalidation, and failure behaviour.
- Never store authoritative ledger entries or financial balances only in cache.
- Non-critical cache failure must not corrupt durable business state.
- Monitor memory, evictions, latency, connections, and availability.

## 9. Background Processing and Messaging

Use a simple durable queue and worker model appropriate to the initial workload when asynchronous processing is needed. Potential workloads include notifications, email, media processing, scheduled tasks, report generation, and approved AI/data jobs.

Requirements:

- Make jobs retry-safe and idempotent where possible.
- Define retry limits, backoff, timeouts, and failure-review or dead-letter handling.
- Persist important job state when losing it could cause business inconsistency.
- Avoid holding database transactions open while waiting for external services.
- Use an outbox or equivalent reliable publication pattern when database changes must produce events.
- Monitor queue depth, job age, failure rate, processing time, and retries.

Kafka, NATS, or another dedicated broker should be introduced only when throughput, replay, retention, fan-out, or decoupling requirements justify it. Do not deploy distributed messaging infrastructure solely in anticipation of future scale.

## 10. CI/CD and Infrastructure Changes

The delivery pipeline should provide repeatable validation and controlled promotion:

1. Check out the reviewed source revision.
2. Install dependencies from locked dependency definitions.
3. Run formatting, linting, type checks, and static analysis.
4. Run relevant unit, integration, and contract tests.
5. Build versioned, traceable artifacts.
6. Run security and dependency checks.
7. Review and apply infrastructure plans through authorized workflows.
8. Deploy to a non-production environment.
9. Run smoke and acceptance checks.
10. Promote the same verified artifact through an authorized production release.
11. Record deployment status and retain a rollback or recovery path.

Use expand-and-contract database changes where appropriate: add backward-compatible structures, deploy compatible code, migrate data, and remove obsolete structures only after dependencies are gone. Destructive production migrations require explicit review and a recovery plan.

Version-control infrastructure configuration where practical. Record and reconcile emergency manual production changes to prevent configuration drift.

## 11. Security, Identity, and Secrets

Align infrastructure controls with the Security Architecture and Privacy specifications.

- Apply least privilege to human, service, and automation identities.
- Require strong authentication and MFA for privileged human access where supported.
- Store secrets in an approved secrets manager or secure deployment facility, never in source control or container images.
- Rotate credentials and revoke access when no longer needed.
- Separate production and non-production credentials.
- Encrypt sensitive data in transit and at rest using supported mechanisms.
- Restrict access to backups, logs, object storage, and operational consoles.
- Audit privileged access and material infrastructure changes.
- Patch operating systems, runtimes, dependencies, and managed-service configurations through a defined maintenance process.
- Establish incident procedures for credential exposure, unauthorized access, and suspected data compromise.

Never place passwords, API keys, private keys, tokens, or sensitive personal data in logs, build output, issue reports, or documentation.

## 12. Observability and Operations

Production runtimes must provide consistent operational telemetry:

- Structured logs with consistent timestamps and correlation identifiers.
- Metrics for request rate, error rate, latency, resource use, and dependency health.
- Distributed traces across service boundaries where supported.
- Actionable alerts tied to service objectives.
- Dashboards for application, database, queue, storage, deployment, and infrastructure health.

OpenTelemetry is the preferred instrumentation direction across TypeScript, Go, and Python. Prometheus and Grafana are candidate metrics and dashboard tools; final products remain open.

Define log retention and access controls; avoid logging secrets and unnecessary sensitive data; correlate requests across web, API, workers, and external dependencies; assign alert ownership and response expectations; and periodically review alert noise.

## 13. Availability, Resilience, Backup, and Recovery

Identify critical dependencies and their failure modes.

- Define health checks and safe degradation for non-critical dependencies.
- Use timeouts, bounded retries, and circuit-breaking or equivalent controls where appropriate.
- Prevent retry storms and unbounded resource consumption.
- Back up databases and critical configuration according to an approved policy.
- Protect backup access separately from routine application access.
- Define backup retention, encryption, and deletion requirements.
- Test restoration and record the result.
- Document recovery procedures for data loss, accidental deletion, credential compromise, and relevant provider/region outages.

Recovery Point Objective (RPO) and Recovery Time Objective (RTO) remain open decisions. Set them according to business impact, legal obligations, service criticality, and affordable recovery capability. Do not claim a recovery guarantee until it is implemented and tested.

Multi-zone or multi-region deployment should be adopted when approved service objectives, provider capabilities, and budget justify it. It is not an automatic first-release requirement.

## 14. Scaling and Capacity Planning

The project has a long-term planning objective of supporting up to 10 million concurrent users. This is a planning objective, not a demonstrated or guaranteed capability.

Capacity planning must use explicit workload models, including concurrent sessions, request rates, read/write ratios, peak traffic, feed/search/messaging/media/notification workloads, upload volume, bandwidth, database transactions and connections, storage growth, background job volume, and geographic distribution.

Scale based on measured bottlenecks:

1. Establish baselines and service-level objectives.
2. Profile application and database behaviour.
3. Optimize queries, indexes, payloads, and hot paths.
4. Scale stateless application instances horizontally where appropriate.
5. Add caching and asynchronous processing only for validated needs.
6. Add replicas, partitioning, or independent services when justified.
7. Validate significant changes with representative load and failure testing.

Do not claim a supported concurrency figure until representative workloads and relevant failure scenarios have been tested and results recorded.

## 15. Cost Governance

Infrastructure cost is a product and operational constraint.

- Set an initial budget and identify who may approve material increases.
- Tag or label resources by environment, service, and ownership where supported.
- Monitor compute, database, storage, network egress, logs, backups, and third-party costs.
- Configure budget and usage alerts where available.
- Set retention and lifecycle policies to control storage and logging growth.
- Review idle and over-provisioned resources.
- Estimate expected and peak workload costs before major scaling decisions.
- Record material cost trade-offs in an ADR.

Do not select an expensive distributed architecture without a measured need and an operating plan.

## 16. Deployment and Change Management

Production deployments must be traceable to a reviewed source revision and known artifact.

Use automated deployments where practical. Select rolling, blue/green, canary, or simpler controlled releases according to component capability and risk; no single strategy is mandatory for every service. Verify health after deployment, define rollback conditions and responsible operators, coordinate application/database changes for compatibility, and record incidents and emergency changes.

The detailed release workflow and approval roles belong in the Deployment and CI/CD specification.

## 17. Open Decisions

| Decision | Current position | Required evaluation |
|---|---|---|
| Cloud provider | Undecided; GCP is a candidate | Region, services, security, cost, support, portability |
| Edge/CDN provider | Cloudflare proposed | Protection, caching, routing, pricing, fit |
| Deployment region(s) | Undecided | Latency, data residency, availability, recovery |
| Compute platform | Undecided | Managed runtime, containers, operations, scaling |
| Kubernetes | Not required initially | Adopt only if measured needs justify it |
| PostgreSQL hosting | Managed service preferred if suitable | Reliability, backups, performance, cost, access |
| Primary object storage | Cloudflare R2 proposed; not yet approved or provisioned | Current pricing, region/data-residency needs, access controls, lifecycle, limits, backup and recovery |
| Object-storage interface | S3-compatible API preferred | SDK compatibility, portability, signed access, migration effort |
| Redis | Conditional | Concrete cache or coordination requirement |
| Queue/event broker | Undecided; start simply | Delivery, throughput, replay, operational burden |
| Infrastructure as Code | Terraform candidate | Provider support, familiarity, state security |
| CI/CD provider | Undecided | Repository integration, security, deployment controls |
| Monitoring products | OpenTelemetry direction; products undecided | Coverage, retention, alerting, cost |
| Backup retention | Undecided | Business, legal, and recovery needs |
| RPO/RTO | Undecided | Business impact and tested recovery |
| Service objectives | Not yet defined | Availability, latency, error budgets, support |
| Initial infrastructure budget | Not yet defined | Approved operating budget and growth assumptions |

Resolve material decisions through review and an ADR. Do not treat candidate technologies as approved selections.

## 18. Acceptance Criteria

This specification is ready for approval when:

- Provider and region options have been evaluated and explicitly recorded.
- Environment isolation and production access boundaries are defined.
- The initial compute topology is documented without unnecessary components.
- Database, object storage, backup, and recovery requirements are assigned to concrete services.
- Secrets, network boundaries, privileged access, and audit requirements are addressed.
- CI/CD and migration-safety requirements are documented.
- Logs, metrics, traces, alert ownership, and operational response expectations are defined.
- Initial cost controls and budget ownership are established.
- Workload assumptions, capacity tests, and service objectives are defined for the intended release.
- Open decisions are resolved or explicitly accepted as launch constraints.

Approval of this document does not mean infrastructure has been provisioned or that any capacity or availability target has been achieved.

## 19. Related Documents

- [System Architecture](01-system-architecture.md)
- [Technology Stack](02-technology-stack.md)
- [Scalability and Capacity](09-scalability-and-capacity.md)
- [Server and Runtime](../08-INFRASTRUCTURE-AND-DEVOPS/01-server-and-runtime.md)
- [Caching and Queues](../08-INFRASTRUCTURE-AND-DEVOPS/02-caching-and-queues.md)
- [Networking and CDN](../08-INFRASTRUCTURE-AND-DEVOPS/03-networking-and-cdn.md)
- [Deployment and CI/CD](../08-INFRASTRUCTURE-AND-DEVOPS/04-deployment-and-ci-cd.md)
- [Monitoring and Observability](../08-INFRASTRUCTURE-AND-DEVOPS/05-monitoring-and-observability.md)
- [Backup and Disaster Recovery](../08-INFRASTRUCTURE-AND-DEVOPS/06-backup-and-disaster-recovery.md)
- [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md)
- [Architecture Decision Records](../09-ENGINEERING-STANDARDS/07-architecture-decision-records.md)

---

**Document status:** Draft — pending review and explicit approval.  
**Implementation status:** Not assessed by this specification.
