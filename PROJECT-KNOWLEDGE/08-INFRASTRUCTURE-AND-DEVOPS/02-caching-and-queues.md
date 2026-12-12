# Caching and Queues Specification

**Document ID:** INF-02  
**Version:** 1.0  
**Status:** Draft  
**Approval Status:** Not Approved  
**Owner:** Platform / Infrastructure  
**Last Updated:** 2026-12-12

**Related Documents:** [Technology Stack](../02-PROJECT-ARCHITECTURE/02-technology-stack.md) · [Infrastructure](../02-PROJECT-ARCHITECTURE/03-infrastructure.md) · [Server and Runtime](01-server-and-runtime.md) · [Backup and Disaster Recovery](06-backup-and-disaster-recovery.md)

---

## 1. Purpose

This document defines the caching, ephemeral-state, background-job, queue, and asynchronous message-processing strategy for the Unified Digital Ecosystem.

Its purpose is to improve application responsiveness and support reliable asynchronous processing without compromising data integrity, module ownership, financial correctness, or operational simplicity.

This specification defines architectural requirements and adoption criteria. It does not mandate Redis, Kafka, NATS, or any other distributed infrastructure for the initial release.

## 2. Core Principles

1. **Database as Source of Truth:** PostgreSQL remains authoritative for durable business and transactional records.
2. **Optional Caching:** Introduce distributed caching only when measured workloads justify it.
3. **No Cache-Only Business Records:** Important business state must never exist exclusively in a cache.
4. **Reliable Background Processing:** Jobs must have explicit lifecycle, retry, failure, and recovery behaviour.
5. **Idempotent Execution:** Repeated job or event delivery must not cause unintended duplicate business operations.
6. **Transactional Consistency:** Use an Outbox pattern or equivalent where database changes must reliably produce asynchronous events.
7. **Module Ownership:** Business modules retain ownership of their workflows and data.
8. **Controlled Complexity:** Do not introduce a dedicated message broker or workflow engine without a documented requirement.
9. **Observable Processing:** Cache behaviour, queue health, processing failures, and delivery delays must be measurable.
10. **Financial Integrity:** Caches, queues, and asynchronous projections must never replace the authoritative financial ledger.

## 3. Caching Architecture

### 3.1 Caching Objectives

Caching may be used to reduce repeated computation, database load, and response latency.

Potential use cases include:

- Frequently requested public content.
- Reusable application configuration.
- Module registry metadata.
- Non-sensitive reference data.
- Expensive computed results.
- Selected read-heavy application projections.
- Short-lived coordination and ephemeral state.
- Distributed rate-limit counters where appropriate.

Caching must solve a measured performance or operational problem rather than being introduced as a default requirement for every module.

### 3.2 Cache Types

| Cache type | Intended use | Initial policy |
|---|---|---|
| Browser cache | Static assets and approved client resources | Use appropriate HTTP caching policies |
| CDN cache | Public, cacheable static content | Configure in the Networking and CDN specification |
| Application memory cache | Small, short-lived, instance-local data | Optional; never authoritative |
| Distributed cache | Shared cache across application instances | Redis only when justified |
| Database query optimization | Reduce unnecessary repeated database work | Prefer query and index optimization first |
| Materialized or derived projections | Expensive read models | Introduce when workload and consistency requirements justify them |

These cache types have different consistency and invalidation characteristics. They must not be treated as interchangeable.

### 3.3 Redis Adoption Policy

Redis is the proposed distributed-cache and ephemeral-state technology in the Technology Stack.

However, Redis is not a mandatory first-release dependency.

Potential use cases:

- Shared application caching.
- Distributed rate-limit counters.
- Short-lived coordination.
- Temporary session-related state where explicitly approved.
- Selected ephemeral application state.
- Workload-specific coordination mechanisms.

Before adopting Redis, document:

- The specific workload and problem.
- Why PostgreSQL or simpler application-level caching is insufficient.
- Required consistency and durability.
- Key naming and ownership.
- Expiration and eviction policy.
- Failure behaviour.
- Memory and connection requirements.
- Security and access controls.
- Monitoring and operational ownership.
- Expected cost and acceptance criteria.

Redis must not become an unstructured shared database for unrelated modules.

## 4. Cache Design and Data Integrity

### 4.1 Cache Key Ownership

Every cache key must have a clear owner and documented purpose.

Cache keys should:

- Use consistent namespacing.
- Identify the relevant module or capability.
- Include resource identity and relevant version or scope information.
- Avoid exposing sensitive personal information.
- Avoid collisions between environments and tenants.
- Support controlled invalidation.

A conceptual naming pattern is:

```text
{environment}:{module}:{resource}:{identifier}:{version}
```

This is a naming convention, not a finalized implementation requirement.

### 4.2 Time-to-Live

Every expiring cache entry must have an intentional TTL.

TTL selection must consider:

- Data volatility.
- Acceptable staleness.
- Business impact.
- Read frequency.
- Invalidation reliability.
- Storage and memory pressure.

Do not assign one universal TTL to every cached resource.

### 4.3 Cache Invalidation

Cache invalidation must be defined for each cached data category.

Possible strategies include:

- TTL-based expiration.
- Explicit invalidation after successful updates.
- Version-based cache keys.
- Event-driven invalidation.
- Controlled refresh or recomputation.

Cache invalidation must not occur before the corresponding authoritative database transaction succeeds.

If invalidation fails, the system must follow a documented fallback strategy, such as bounded TTLs or version-based reads.

### 4.4 Cache Failure Behaviour

The application must distinguish between critical dependencies and optional cache services.

Requirements:

- A non-critical cache outage must not corrupt durable business data.
- Cache misses must have a safe fallback.
- Cache failure must not cause uncontrolled database traffic.
- Retry behaviour must be bounded.
- Timeouts and circuit-breaking behaviour may be used where justified.
- Cache recovery must not create uncontrolled request spikes.
- Cache availability and failure rates must be monitored.

Where fallback to PostgreSQL could overload the database, apply appropriate concurrency limits, request controls, or temporary degradation.

## 5. Sensitive and Financial Data

Caching sensitive information requires an explicit security and privacy assessment.

Requirements:

- Do not cache secrets, authentication credentials, or private keys.
- Avoid caching sensitive personal information unless there is a documented requirement and adequate protection.
- Apply tenant and resource isolation to every cache lookup.
- Never rely on cached authorization decisions beyond their approved validity.
- Invalidate access-related cache entries when permissions or relevant ownership change.
- Prevent private or personalized content from being exposed through shared caches.

### 5.1 Financial Data Restrictions

The Finance and Economy domain owns authoritative financial calculations and records.

Therefore:

- Never use Redis or another cache as the authoritative financial ledger.
- Never treat cached wallet balances as the source of truth.
- Never use cache-only state to authorize payouts, refunds, or financial postings.
- Revalidate financial operations against authoritative records and applicable domain rules.
- Preserve database transaction atomicity and idempotency.
- Reconcile derived financial projections against authoritative ledger records.

Financial read models may be cached for display or reporting only when their consistency limitations are understood and clearly handled.

## 6. Background Processing Architecture

### 6.1 Purpose

Background processing handles tasks that do not need to complete inside the original user-facing request.

Potential workloads include:

- Email and notification delivery.
- Media processing and transformations.
- Scheduled operations.
- Report generation.
- Data exports.
- Approved AI and data-processing tasks.
- Search-index updates.
- Event-driven integrations.
- Other approved asynchronous workloads.

### 6.2 Initial Processing Model

The initial architecture should use the simplest reliable processing model supported by the actual workload.

Requirements:

- Do not create a separate worker deployment without a workload or isolation requirement.
- Keep job execution separate from unrelated request-handling responsibilities.
- Use durable job state where losing a job could cause business inconsistency.
- Keep job ownership within the responsible business module or platform capability.
- Define job payload contracts and versioning.
- Avoid placing large binary files directly inside queue messages; use controlled object-storage references where appropriate.
- Define job timeouts, concurrency, retries, and failure handling.
- Ensure that worker shutdown does not silently discard important work.

The exact initial queue implementation remains an open decision.

Redis must not automatically be selected as a durable queue merely because it is available as a caching technology.

## 7. Queue and Job Lifecycle

### 7.1 Job States

A job-processing implementation should support an explicit lifecycle equivalent to:

| State | Meaning |
|---|---|
| Pending | Accepted and waiting for processing |
| Processing | Currently being executed |
| Completed | Successfully finished |
| Retry Scheduled | Failed temporarily and eligible for another attempt |
| Failed | Unsuccessful and no longer eligible for automatic retry |
| Dead Letter | Isolated for investigation or controlled recovery |
| Cancelled | Explicitly cancelled where the operation permits cancellation |

The implementation may use different internal names, provided the lifecycle and transitions remain clear.

### 7.2 Job Metadata

A durable job record or equivalent processing mechanism should retain the information necessary for safe execution and operational investigation.

Potential metadata includes:

- Unique job identifier.
- Owning module or capability.
- Job type and schema version.
- Resource or entity reference.
- Creation and scheduling time.
- Current processing state.
- Attempt count.
- Next eligible execution time.
- Processing start and completion timestamps.
- Last failure category.
- Correlation identifier.
- Idempotency reference where required.

Do not place unnecessary personal, financial, or confidential information in queue payloads or logs.

The exact data model belongs in the relevant data and implementation specifications.

## 8. Reliability and Delivery Guarantees

### 8.1 Idempotency

Job and event handlers must be designed to tolerate duplicate delivery where duplicate delivery is possible.

Requirements:

- Use stable job or event identifiers.
- Define an idempotency boundary for each operation.
- Record completion or processing outcomes where necessary.
- Use database constraints and transactions to prevent duplicate authoritative changes.
- Make retries safe.
- Distinguish a repeated request from a new business operation.

For financial operations, idempotency must be enforced against authoritative financial records, not only through queue state.

### 8.2 Retry Policy

Retries must be controlled and workload-specific.

Each retryable job must define:

- Which failures are retryable.
- Which failures are permanent.
- Maximum retry attempts.
- Retry delay and backoff strategy.
- Execution timeout.
- Handling after retry exhaustion.

Use bounded exponential backoff with jitter where appropriate to reduce synchronized retry spikes.

Do not retry permanent validation, authorization, or business-rule failures indefinitely.

### 8.3 Dead-Letter Handling

Jobs that cannot be completed after the approved retry policy must be isolated for investigation.

Dead-letter handling must support:

- Failure classification.
- Diagnostic information without sensitive-data leakage.
- Authorized review.
- Controlled retry or replay.
- Manual resolution where required.
- Auditability of administrative actions.

Replaying a failed job must preserve idempotency and must not create duplicate financial or business effects.

### 8.4 Ordering and Concurrency

Not every workload requires strict processing order.

Where order matters, define the ordering boundary explicitly, such as per resource, user, organization, or business workflow.

Requirements:

- Avoid assuming global ordering across independent workers.
- Apply concurrency limits to protect dependencies.
- Prevent simultaneous processing from violating business invariants.
- Use appropriate database locking or optimistic concurrency controls where necessary.
- Define behaviour for delayed, duplicated, and out-of-order events.

## 9. Transactional Outbox and Event Delivery

When an important database transaction must produce an asynchronous event, the system must use a reliable publication mechanism.

The preferred pattern is a Transactional Outbox or an equivalent design.

Conceptual flow:

```text
Business Request
      |
      v
Database Transaction
      |
      +---- Update Authoritative Business Data
      |
      +---- Insert Outbox Record
      |
      v
Transaction Commit
      |
      v
Outbox Publisher
      |
      v
Queue / Messaging Transport
      |
      v
Consumer
      |
      v
Idempotent Processing
```

Requirements:

- Business data and its outbox record must commit atomically.
- Publication must be retried safely.
- Consumers must handle duplicate delivery.
- Outbox records must have a controlled lifecycle.
- Publication failures must be observable.
- Event schemas must be versioned.
- Sensitive data must not be included unnecessarily.
- Cross-module consumers must use documented contracts.

The outbox is a reliability mechanism. It does not require Kafka or another dedicated broker.

The detailed event contracts and cross-module integration standards belong in Event-Driven Architecture.

## 10. Message Broker Adoption

Kafka, NATS, or another dedicated messaging broker is not a mandatory first-release dependency.

A dedicated broker may be considered when evidence demonstrates a need for:

- High-volume asynchronous event delivery.
- Multiple independent consumers.
- Durable event retention and replay.
- High-throughput fan-out.
- Stronger producer/consumer decoupling.
- Workload isolation.
- Independent consumer scaling.
- Requirements that the existing processing model cannot satisfy.

Before adoption, document:

1. The specific workload and limitations of the existing solution.
2. Delivery, retention, ordering, and replay requirements.
3. Consumer ownership and failure handling.
4. Security and access control.
5. Operational complexity and monitoring.
6. Capacity and performance evidence.
7. Cost and recovery implications.
8. Migration and rollback strategy.

A message broker must not be introduced solely because the platform has a large long-term user target.

## 11. Scheduling and Recurring Jobs

Scheduled processing must have explicit ownership and execution rules.

Requirements:

- Define the schedule and responsible module.
- Use a consistent time-zone strategy.
- Prefer UTC for internal scheduling and timestamp storage.
- Account for daylight-saving changes where relevant.
- Prevent unintended duplicate execution.
- Define behaviour when a scheduled run is missed.
- Support controlled cancellation or rescheduling where appropriate.
- Record execution results and failures.

Recurring jobs that create business or financial effects must use idempotency and appropriate authorization.

A scheduler must not be treated as a substitute for a durable job-processing system when job persistence is required.

## 12. Security and Access Control

Caching and queue infrastructure must be protected as part of the platform security boundary.

Requirements:

- Restrict network access to approved application and worker identities.
- Use authentication and least-privilege access.
- Encrypt traffic where supported and required by the deployment environment.
- Keep credentials outside source control.
- Separate development, staging, and production resources.
- Validate job payloads before processing.
- Enforce authorization within the responsible application workflow.
- Do not trust a queue message merely because it came from an internal component.
- Audit privileged job replay, cancellation, and administrative actions.
- Prevent untrusted input from triggering unrestricted internal processing.

A worker must independently validate the resource, operation, and authorization context required for its task.

## 13. Monitoring and Operational Management

Production caching and processing components must provide operational visibility.

### 13.1 Cache Monitoring

Monitor relevant indicators:

- Cache hit and miss rates.
- Cache latency.
- Memory usage.
- Evictions.
- Connection usage.
- Error and timeout rates.
- Availability.
- Invalidation failures.

Cache metrics must be interpreted in relation to application latency and database load.

### 13.2 Queue Monitoring

Monitor:

- Queue depth.
- Oldest pending job age.
- Job throughput.
- Processing duration.
- Failure rate.
- Retry count.
- Dead-letter volume.
- Worker availability.
- Consumer lag where applicable.
- Outbox publication delay.
- External dependency failures.

Alert thresholds must be defined from workload behaviour and approved service objectives rather than arbitrary universal numbers.

### 13.3 Operational Controls

Authorized operators should be able to:

- Inspect job status.
- Review failure information.
- Identify processing delays.
- Retry eligible failed jobs.
- Replay approved events where supported.
- Cancel eligible jobs.
- Investigate dead-letter records.
- Review administrative actions.

All manual interventions must follow authorization and audit requirements.

## 14. Backup and Recovery

Cache and queue recovery requirements depend on whether the underlying data is durable or reconstructable.

Requirements:

- Identify which cache contents can be safely rebuilt.
- Identify which job and event records must survive infrastructure failure.
- Protect durable job state and outbox records through the database backup strategy.
- Define broker-specific persistence and recovery only if a broker is adopted.
- Do not assume Redis persistence or replication is enabled or sufficient without provider and configuration verification.
- Test recovery of important pending jobs and event-processing state.
- Prevent recovery procedures from replaying financial operations without idempotency safeguards.

Cache contents that are safely derived from authoritative data generally do not require the same backup priority as durable business records.

Detailed backup and restoration requirements belong in Backup and Disaster Recovery.

## 15. Technologies Not Required by Default

| Technology | Adoption condition |
|---|---|
| Redis | Measured distributed-cache or ephemeral-state requirement |
| Redis-backed queue | Verified queue durability, delivery, and operational requirements |
| Kafka | Demonstrated event throughput, retention, replay, or consumer-decoupling requirement |
| NATS | A documented messaging requirement that justifies its operational model |
| Dedicated workflow engine | Complex persisted workflows that exceed simpler job/state handling |
| Separate worker deployment | Independent resource, scaling, isolation, or release requirement |
| Dedicated cache cluster | Measured workload and availability requirements |
| Distributed scheduling platform | Scheduling complexity that cannot be handled reliably by a simpler solution |

Every additional dependency requires a documented use case, owner, security review, cost assessment, operational plan, and acceptance criteria.

## 16. Open Decisions

| Decision | Current position |
|---|---|
| Initial cache implementation | Open |
| Redis adoption | Conditional |
| Cache TTL policies | Workload-dependent |
| Cache invalidation strategy | Defined per resource |
| Initial durable queue implementation | Open |
| Background worker deployment | Workload-dependent |
| Transactional Outbox implementation | Required where reliable event publication is necessary |
| Message broker | Not required by default |
| Kafka / NATS selection | Open, if future requirements justify adoption |
| Job retention policy | Open |
| Retry limits and backoff | Defined per workload |
| Dead-letter review ownership | To be assigned |
| Queue and cache alert thresholds | Requires workload evidence |
| Scheduling implementation | Open |
| Production resource sizing | Requires representative testing |

No open decision should be treated as a finalized technology selection.

## 17. Acceptance Criteria

This document is ready for approval when:

1. Cache responsibilities and boundaries are clearly defined.
2. PostgreSQL remains the authoritative source of business data.
3. Redis is correctly treated as optional infrastructure.
4. Cache keys, TTLs, invalidation, and failure behaviour have defined requirements.
5. Sensitive and financial data restrictions are documented.
6. Background-job ownership and lifecycle are specified.
7. Retry, idempotency, ordering, and dead-letter requirements are documented.
8. Transactional Outbox requirements are defined for reliable event publication.
9. Dedicated broker adoption criteria are explicit.
10. Scheduling and recurring-job requirements are addressed.
11. Security and authorization controls are documented.
12. Cache and queue monitoring requirements are specified.
13. Recovery dependencies are linked to Backup and Disaster Recovery.
14. Open implementation decisions remain clearly identified.
15. Related documentation links and terminology are verified.

Approval of this document does not mean Redis, a message broker, or a worker infrastructure has been deployed or production-tested.

## 18. Related Documents

- [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md)
- [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md)
- [Technology Stack](../02-PROJECT-ARCHITECTURE/02-technology-stack.md)
- [Infrastructure](../02-PROJECT-ARCHITECTURE/03-infrastructure.md)
- [Server and Runtime](01-server-and-runtime.md)
- [Networking and CDN](03-networking-and-cdn.md)
- [Deployment and CI/CD](04-deployment-and-ci-cd.md)
- [Monitoring and Observability](05-monitoring-and-observability.md)
- [Backup and Disaster Recovery](06-backup-and-disaster-recovery.md)
- [Database Architecture](../05-DATA-AND-API/01-database-architecture.md)
- [Data Ownership and Integrity](../05-DATA-AND-API/04-data-ownership-and-integrity.md)
- [Event-Driven Architecture](../05-DATA-AND-API/06-event-driven-architecture.md)
- [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md)

---

**Document status:** Draft — pending review and explicit approval.  
**Implementation status:** Not assessed by this specification.
