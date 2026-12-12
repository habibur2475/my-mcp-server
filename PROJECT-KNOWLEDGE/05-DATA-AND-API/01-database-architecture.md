# Database Architecture Specification

**Document ID:** DATA-01\
**Version:** 1.0\
**Status:** Draft\
**Approval Status:** Not Approved\
**Implementation Status:** Not Started\
**Owner:** Platform Architecture / Database Engineering\
**Last Updated:** 2026-12-12

**Related Documents:** Project Overview · System Architecture · Technology Stack · Infrastructure · Platform Core Architecture · Module Boundaries and Domain Ownership · Authentication and Users · Roles and Permissions · Organization and Tenancy · Media and Storage · Server and Runtime · Caching and Queues · Backup and Disaster Recovery · Data Ownership and Integrity · API Standards and Contracts

---

## 1. Purpose and Scope

This specification defines the database architecture for the Unified Digital Ecosystem.

It establishes the database technology, logical data ownership, persistence boundaries, data integrity requirements, tenant isolation, transaction management, indexing, migration governance, connection management, backup integration, and database scaling strategy.

The database architecture must support:

- One unified platform with multiple independently governed business domains.
- Shared platform identity across personal and organizational contexts.
- Independent ownership of business-module data.
- Secure multi-tenant operations.
- Financially reliable transactions and ledger records.
- High-volume social, learning, marketplace, messaging, and media-related workloads.
- Asynchronous processing and cross-module integration.
- Incremental growth without premature distributed database complexity.

This document defines architecture requirements, not a completed database schema or production deployment.

Detailed table definitions, column specifications, indexes, constraints, and executable SQL belong in the Database Schema and Migration-Ready SQL documents.

## 2. Architectural Decisions

| Area                    | Architectural decision                                                   | Status               |
| ----------------------- | ------------------------------------------------------------------------ | -------------------- |
| Primary database        | PostgreSQL                                                               | Selected target      |
| Database responsibility | Authoritative transactional persistence                                  | Required             |
| Initial topology        | Shared PostgreSQL deployment                                             | Recommended baseline |
| Logical ownership       | Module-owned tables, relationships and migrations                        | Required             |
| Database separation     | Only when measured requirements justify it                               | Conditional          |
| ORM                     | Existing stack candidate requires final confirmation                     | Open                 |
| Migration tooling       | Versioned, reviewed migrations; Prisma Migrate is a documented candidate | Open                 |
| Connection pooling      | Bounded application connections and controlled aggregate pool            | Required             |
| Redis                   | Optional; never authoritative for durable records                        | Conditional          |
| Read replicas           | Only for demonstrated read-scaling needs                                 | Conditional          |
| Partitioning            | Only for identified large-table and query workloads                      | Conditional          |
| Sharding                | Not part of the initial implementation                                   | Deferred             |
| Analytics database      | Not required initially                                                   | Deferred             |

These decisions preserve the existing Technology Stack and Infrastructure direction. They do not approve a specific hosting provider, database instance size, ORM version, or production configuration.

## 3. Database Architecture Principles

### 3.1 PostgreSQL as the Source of Truth

PostgreSQL is the authoritative store for durable transactional and business records.

Application memory, Redis, search indexes, object storage metadata caches, analytics projections, and frontend state must not replace authoritative database records.

### 3.2 One Owner per Data Domain

Every authoritative record must belong to one platform capability or business module.

The owner is responsible for:

- Data definitions and business meaning.
- Creation and modification rules.
- Validation and integrity.
- Repository and persistence implementation.
- Schema migrations.
- Data retention and lifecycle.
- Authorized access interfaces.
- Domain-specific data tests.

Other modules must use approved contracts or authorized projections.

### 3.3 Shared Infrastructure, Separate Ownership

The initial architecture may use one PostgreSQL deployment and one managed database service.

This does not authorize unrestricted access between modules.

Physical database sharing must not become shared business ownership.

### 3.4 Strong Integrity at the Database Boundary

Use appropriate database constraints in addition to application-level validation.

Critical relationships and invariants must not depend exclusively on frontend validation or assumptions in application code.

### 3.5 Evidence-Based Complexity

Prefer a simple relational design until actual workloads demonstrate the need for additional infrastructure.

Do not introduce sharding, multiple database clusters, distributed transactions, or a dedicated analytical database merely to anticipate hypothetical scale.

## 4. Logical Database Architecture

### 4.1 Data Ownership Layers

The database must support these logical ownership areas:

| Ownership area      | Responsible capability            | Examples                                                 |
| ------------------- | --------------------------------- | -------------------------------------------------------- |
| Platform identity   | Identity and Authentication       | Accounts, identities, credentials, sessions              |
| Authorization       | Roles and Permissions             | Permissions, role assignments, policy references         |
| Organization        | Organization and Tenancy          | Tenants, organizations, memberships, teams               |
| Shared capabilities | Relevant Platform Core capability | Notifications, messaging, media metadata, workflow state |
| Social              | Social module                     | Posts, reactions, comments, connections                  |
| Learning            | Learning module                   | Courses, enrolments, progress, completion                |
| Quiz                | Quiz module                       | Questions, assessments, attempts, results                |
| Forum               | Forum module                      | Topics, discussions, answers, votes                      |
| Blog                | Blog module                       | Articles, revisions, editorial state                     |
| Jobs                | Jobs module                       | Vacancies, applications, recruitment stages              |
| Freelance           | Freelance Marketplace             | Projects, proposals, contracts, milestones               |
| E-commerce          | E-commerce module                 | Products, inventory, orders, returns                     |
| Stock Media         | Stock Media module                | Assets, licenses, contributor submissions                |
| Advertising         | Advertising module                | Campaigns, placements, delivery records                  |
| Productivity Tools  | Tools module                      | Tool-specific configurations and records                 |
| Finance             | Finance and Economy               | Ledger, wallet, payment, refund, payout records          |
| Administration      | Security and Admin                | Administrative controls and relevant audit records       |

The detailed ownership matrix in ARC-08 remains authoritative for business boundaries.

### 4.2 Logical Architecture Diagram
\`\`\`mermaid
flowchart TB
    subgraph APP["Application and Backend"]
        API["NestJS Core API"]
        WORKER["Background Worker"]
    end

    subgraph DOMAINS["Domain-Owned Persistence"]
        ID["Identity and Authorization"]
        ORG["Organization and Tenancy"]
        CORE["Shared Platform Capabilities"]
        BUSINESS["Business Modules"]
        FINANCE["Finance and Economy"]
    end

    subgraph DATA["Data Infrastructure"]
        PG[("PostgreSQL")]
        CACHE[("Optional Redis")]
        OBJECT["S3-Compatible Object Storage"]
    end

    API --> ID
    API --> ORG
    API --> CORE
    API --> BUSINESS
    API --> FINANCE

    WORKER --> CORE
    WORKER --> BUSINESS
    WORKER --> FINANCE

    ID --> PG
    ORG --> PG
    CORE --> PG
    BUSINESS --> PG
    FINANCE --> PG

    API -. "Optional cache" .-> CACHE
    WORKER -. "Optional coordination" .-> CACHE

    CORE --> OBJECT
    BUSINESS --> OBJECT
\`\`\`

This is a logical ownership diagram. It does not imply unrestricted database access or a separate deployment for each domain.

### 4.3 Physical Database Organization

Initial implementation requirements:

- Use one primary PostgreSQL deployment where operationally suitable.
- Maintain explicit module ownership of tables and migrations.
- Use a consistent naming convention for schemas, tables, constraints, and indexes.
- Prevent modules from directly querying or modifying another module's private tables.
- Keep infrastructure adapters separate from business-domain repositories.
- Document any shared reference data and its authoritative owner.

A PostgreSQL schema-per-module arrangement may be evaluated during implementation. It must be compatible with the selected ORM, migration workflow, database permissions, and development complexity.

The final physical schema organization is an implementation decision requiring validation. A PostgreSQL schema name alone is not a security boundary.

## 5. Platform Identity and Organization Data

### 5.1 Global Identity

A platform identity must be independent of organization membership.

The database design must support:

- One global identity for a person.
- Multiple organizations and tenant memberships.
- Separate human and machine identities.
- Account and credential lifecycle.
- Session and authentication state.
- Account verification and security-related records.

Organization-specific membership must not duplicate the global identity record.

### 5.2 Organization and Tenant Relationships

The data model must distinguish:

- Identity.
- Tenant.
- Organization.
- Organizational unit.
- Team.
- Membership.
- Role assignment.
- Resource ownership.

A tenant is a security and data-isolation boundary. An organization is an organizational entity.

Do not treat an organization ID, role label, or user-supplied tenant ID as proof of authorization.

### 5.3 Tenant-Scoped Records

Tenant-owned records must have an authoritative tenant association or an equivalent enforceable ownership relationship.

Requirements:

- Validate tenant context on every protected operation.
- Include tenant scope in relevant query conditions.
- Use tenant-aware unique constraints where business uniqueness is tenant-specific.
- Use appropriate composite foreign-key constraints to prevent invalid cross-tenant relationships.
- Include tenant context in relevant cache keys and asynchronous events.
- Enforce isolation in exports, reports, search, and media access.
- Revalidate authorization for delayed background operations.

Public and genuinely personal resources may use separately defined ownership models where tenant context is not applicable.

Do not add nullable \`tenant_id\` indiscriminately to every table. The ownership model must determine the correct scope.

## 6. Relational Data Modeling Standards

### 6.1 Normalization

Use relational normalization to prevent unnecessary duplication and update anomalies.

Denormalization is permitted when justified by:

- Read performance.
- Reporting requirements.
- Feed or discovery workloads.
- Explicit read-model design.
- Measured query bottlenecks.

Denormalized records must identify their source of truth and update or reconciliation mechanism.

### 6.2 Primary Keys and Identifiers

Requirements:

- Use stable, globally unique identifiers for records that cross module or service boundaries.
- PostgreSQL native UUID is an acceptable identifier type.
- UUIDv7 may be evaluated where time-ordered identifiers improve index locality.
- Do not expose sequential internal identifiers as security tokens.
- Identifier generation and uniqueness guarantees must be consistent across API, database, and asynchronous workflows.

The final identifier-generation strategy must be documented before schema implementation.

### 6.3 Foreign Keys and Relationships

Use foreign keys for relationships that can be enforced within the owning database boundary.

Requirements:

- Define explicit relationship ownership.
- Use appropriate \`ON DELETE\` behaviour.
- Avoid cascading deletion of critical historical or financial records.
- Use composite constraints when required to enforce tenant consistency.
- Avoid direct foreign-key dependencies on another module's private implementation unless the architecture explicitly approves that shared relationship.

Cross-module references should normally use stable identifiers and published contracts rather than private table coupling.

### 6.4 Timestamps

Use timezone-aware PostgreSQL timestamps for application event and lifecycle times.

Requirements:

- Store operational timestamps consistently in UTC.
- Convert to the user's or organization's local timezone at the presentation boundary.
- Distinguish creation, update, publication, expiry, and business-event timestamps where they have different meanings.
- Avoid relying on client-provided timestamps as authoritative event time.

### 6.5 Monetary Values

Authoritative monetary values must use exact numeric representations.

Permitted representations must follow the currency's accounting rules:

- Integer minor units where suitable.
- Exact decimal types where required.

Binary floating-point values must never be used for authoritative monetary calculations.

Currency must be explicit wherever a monetary amount is stored. Currency precision and rounding rules belong to Finance and Economy.

### 6.6 Status and Lifecycle Fields

Business state must be represented through explicit domain states and validated transitions.

Avoid uncontrolled free-text status values.

Do not use soft deletion as a universal default. Each module must define whether records are:

- Physically deleted.
- Soft-deleted.
- Archived.
- Anonymized.
- Retained for audit or legal obligations.

Financial records and required historical evidence must follow Finance and applicable retention requirements.

## 7. Indexing and Query Design

### 7.1 Indexing Principles

Indexes must support actual query patterns, not simply duplicate every column in a table.

Use indexes based on:

- Primary-key and foreign-key access.
- Tenant-scoped lookups.
- Common filters and sort orders.
- Unique business constraints.
- Time-range queries.
- High-frequency relationship traversals.
- Background-job selection and processing.
- Feed, search, and discovery access patterns.

### 7.2 Composite Indexes

Composite indexes should reflect the order and selectivity of real query predicates.

For tenant-scoped data, evaluate indexes that combine tenant identity with relevant filtering, relationship, or ordering fields.

Do not assume that placing every column into one large index improves performance.

### 7.3 Partial and Specialized Indexes

Use partial indexes, expression indexes, and other PostgreSQL features only where measured query patterns justify them.

Specialized index types must be introduced with:

- A documented query requirement.
- A migration plan.
- Performance testing.
- Storage and maintenance evaluation.

### 7.4 Query Safety and Efficiency

All database operations must:

- Use parameterized queries or safe ORM query APIs.
- Avoid unsafe string concatenation.
- Avoid unbounded result sets.
- Use pagination for potentially large collections.
- Avoid N+1 query patterns.
- Select only required columns.
- Apply tenant and authorization scope before returning data.
- Use suitable query timeouts and cancellation behaviour.
- Monitor slow queries and execution plans.

Pagination strategy must match the workload. Cursor/keyset pagination should be evaluated for large or frequently changing feeds and listings.

### 7.5 Query Governance

Important high-volume queries must have documented performance expectations and representative test coverage.

Query optimization must be based on actual execution plans and measurements, not assumptions.

## 8. Transaction Management and Data Consistency

### 8.1 Domain Transactions

Use PostgreSQL transactions for operations that require atomic changes within an owning domain.

Examples include:

- Creating a business resource and its required relationships.
- Updating inventory with an associated order state.
- Recording an assessment attempt and its result.
- Updating a contract milestone and its authoritative state.
- Posting a financial transaction under Finance controls.

A transaction must remain as short as practical.

Do not hold database transactions open while waiting for external APIs, payment providers, file processing, or user interaction.

### 8.2 Cross-Module Workflows

Cross-module workflows must preserve each domain's ownership.

Requirements:

- Define the initiating domain.
- Define each authoritative record owner.
- Define synchronous or asynchronous integration.
- Define expected consistency.
- Use idempotent commands and event processing.
- Define retries, failure handling, and reconciliation.
- Use compensating actions only where business rules permit them.

Do not assume that a single unrestricted transaction across all modules is the default integration strategy.

### 8.3 Transactional Outbox

Where a committed database change must reliably produce an asynchronous event, use a transactional outbox or an equivalent proven consistency pattern.

The business change and outbox record must be committed atomically within the same database transaction.

The publisher must support:

- Safe repeated delivery.
- Retry handling.
- Delivery monitoring.
- Failure recovery.
- Event versioning.
- Duplicate detection.

Consumers must be idempotent. Event delivery must not be treated as exactly-once execution.

The outbox implementation and event contracts belong in Event-Driven Architecture and Caching and Queues specifications.

### 8.4 Isolation and Concurrency

Use transaction isolation appropriate to the business operation.

Default to PostgreSQL's standard transaction behaviour unless stronger isolation is required by a documented invariant.

For concurrent updates:

- Use appropriate row locking or optimistic concurrency controls.
- Prevent lost updates.
- Handle deadlocks and serialization failures safely.
- Retry only operations that are safe to retry.
- Avoid locking unrelated records unnecessarily.

Financial operations require stricter domain-specific concurrency and integrity controls.

## 9. Finance and Financial Data Integrity

Finance and Economy is the sole authoritative owner of financial records.

Database architecture must support:

- Double-entry ledger integrity.
- Atomic financial postings.
- Exact monetary representation.
- Explicit currency.
- Idempotent transaction processing.
- Immutable or controlled financial history.
- Auditable adjustments and reversals.
- Reconciliation.
- Controlled payout and refund state.
- Appropriate authorization and access restrictions.

Business modules may own commercial records such as orders, contracts, enrolments, and licensing workflows. They must not directly modify wallet balances or authoritative ledger entries.

Financial projections, cached balances, dashboards, and analytics must never replace the ledger as the source of truth.

The detailed accounting model, chart of accounts, posting rules, and financial state transitions belong in Finance and Economy specifications.

## 10. Data Security and Privacy

### 10.1 Database Access

- Keep PostgreSQL inaccessible from the public internet by default.
- Use authenticated application and operational identities.
- Apply least-privilege database permissions.
- Separate production, staging, and development credentials.
- Restrict administrative database access.
- Rotate credentials through an approved secret-management process.
- Never commit credentials or connection strings containing secrets.

### 10.2 Application-Level Authorization

Every protected data operation must validate identity, permission, resource scope, ownership, and tenant context.

A database record's existence does not imply that a requester may access it.

### 10.3 Database-Level Isolation

Database constraints and access controls should reinforce application-level tenant isolation where supported.

PostgreSQL Row-Level Security (RLS) may be evaluated as defense in depth.

RLS must not be enabled casually. Before production use, validate:

- Correct policy coverage.
- Trusted tenant-context propagation.
- Transaction-local context handling.
- Connection-pool reuse behaviour.
- Background-worker and administrative access.
- Table-owner and privileged-role bypass behaviour.
- Migration and test compatibility.

RLS does not replace application authorization or module ownership.

### 10.4 Sensitive Data

Classify data according to sensitivity and business requirements.

Protect sensitive data through appropriate:

- Encryption in transit and at rest.
- Restricted database access.
- Field-level protection where justified.
- Password hashing using an approved password-hashing algorithm.
- Token and secret minimization.
- Audit controls.
- Retention and deletion policies.

Never store plaintext passwords or expose sensitive values through logs, error messages, analytics, or unrestricted exports.

### 10.5 Audit Data

Security, administrative, and financial audit records must have clear ownership and controlled modification policies.

Audit data must identify relevant actors, actions, resources, timestamps, and context without unnecessarily copying sensitive personal data.

## 11. Database Migrations and Schema Governance

### 11.1 Migration Ownership

Each module owns its database migrations.

A migration must:

- Belong to an identified module or shared capability.
- Be version-controlled.
- Have a clear purpose.
- Be reviewed.
- Be repeatable in supported environments.
- Preserve required data.
- Include rollback or recovery considerations.
- Be tested against a representative database state.

### 11.2 Migration Tooling

Prisma and Prisma Migrate are documented candidates in the existing Server and Runtime specification.

The final ORM and migration-tool decision remains subject to stack approval and validation against the chosen module/schema organization.

Do not introduce multiple competing migration systems for the same database without a documented architectural reason.

### 11.3 Safe Schema Evolution

Use expand-and-contract migration practices where appropriate:

1. Add backward-compatible structures.
2. Deploy code that supports old and new structures.
3. Backfill or migrate data safely.
4. Switch application behaviour.
5. Verify all consumers and background jobs.
6. Remove obsolete structures only after compatibility is established.

Destructive production migrations require explicit review, a recovery plan, and appropriate backup verification.

### 11.4 Migration Execution

Production migrations must:

- Run through a controlled deployment process.
- Avoid concurrent uncontrolled execution.
- Use appropriate locking and timeout strategies.
- Be observable.
- Fail safely.
- Be compatible with the deployed application version.

A migration must not depend on arbitrary manual edits to production data.

## 12. Connection Management and Pooling

### 12.1 Bounded Connections

All application runtimes and workers must use bounded database connection pools.

The total connection budget must account for:

- API instances.
- Web or server-rendering processes that access PostgreSQL.
- Background workers.
- Realtime workloads if introduced.
- Administrative and migration connections.
- Monitoring and operational tools.
- Reserved database capacity.

Application replicas must not independently consume unlimited database connections.

### 12.2 Connection Pooling

PgBouncer or an equivalent connection-pooling solution may be evaluated based on the selected hosting environment and database-driver compatibility.

Before adoption, validate:

- Transaction-pooling compatibility.
- Prepared-statement behaviour.
- Session-level features.
- ORM connection handling.
- Migration requirements.
- Timeout and failure behaviour.

Connection pooling must not be configured independently by every runtime without an aggregate connection budget.

### 12.3 Capacity Limits

Do not invent fixed connection counts or database instance sizes before selecting the provider and testing representative workloads.

The final limits must be established through:

- Provider limits.
- Application concurrency tests.
- Query latency.
- Connection wait time.
- Transaction duration.
- Worker concurrency.
- Database CPU, memory, and I/O measurements.

## 13. Caching, Replicas and Derived Data

### 13.1 Cache Policy

PostgreSQL remains authoritative for durable records.

Redis is optional and may be used for suitable short-lived or distributed workloads.

Cache design must define:

- Cache ownership.
- Key namespacing.
- Tenant context.
- Expiration and invalidation.
- Failure behaviour.
- Data sensitivity.
- Consistency expectations.

Financial balances and important business records must not exist exclusively in Redis.

### 13.2 Read Replicas

Read replicas may be introduced when measured read workloads justify them.

Before routing reads to replicas, define:

- Acceptable replication lag.
- Read-after-write requirements.
- Consistency-sensitive query paths.
- Failover behaviour.
- Monitoring and alerting.

Queries requiring immediate consistency must use an appropriate authoritative read path.

### 13.3 Read Models and Projections

Search, analytics, dashboards, feeds, and other derived read models may use projections where justified.

Each projection must identify:

- Source module.
- Source record identifier.
- Update mechanism.
- Consistency expectations.
- Deletion and correction behaviour.
- Rebuild and reconciliation process.

A projection must not become a competing source of truth.

## 14. Partitioning and Sharding Strategy

### 14.1 Initial Position

Do not partition or shard the database by default.

Start with a well-indexed PostgreSQL design and a measured workload.

### 14.2 Partitioning

Evaluate table partitioning when:

- A table becomes sufficiently large.
- Query patterns align with a partition key.
- Retention or archival benefits are measurable.
- Maintenance or query performance is demonstrably constrained.

Partitioning must include unique-constraint, foreign-key, migration, query-planning, and operational considerations.

### 14.3 Sharding

Sharding is a future architectural option, not an initial requirement.

Before sharding, demonstrate that simpler options are insufficient:

- Query and index optimization.
- Connection management.
- Database capacity improvements.
- Read replicas.
- Table partitioning.
- Workload isolation.
- Archival and retention improvements.

Any sharding proposal must define:

- Shard-key strategy.
- Data placement and routing.
- Cross-shard query limitations.
- Transaction boundaries.
- Unique identifier strategy.
- Tenant and resource isolation.
- Rebalancing and migration.
- Backup and disaster recovery.
- Operational monitoring and failure recovery.

Do not promise a particular concurrent-user capacity merely because a sharding strategy is documented.

## 15. Backup, Recovery and Data Lifecycle

Database backup and recovery must follow the Backup and Disaster Recovery specification.

Requirements:

- Protect database backups and recovery logs.
- Use provider-managed backup and point-in-time recovery where suitable.
- Define approved RPO and RTO before production.
- Restrict backup and restore access.
- Test full restoration in an isolated environment.
- Verify schema and migration compatibility after restore.
- Verify critical relationships and financial ledger integrity.
- Coordinate database recovery with dependent object-storage recovery.
- Record restore-test results.

Data lifecycle requirements include:

- Retention.
- Archival.
- Deletion.
- Anonymization.
- Legal holds where applicable.
- Historical reference preservation.
- Backup expiry and privacy requirements.

A successful backup job alone does not establish recoverability.

## 16. Database Observability and Performance

Monitor database health and workload behaviour through appropriate metrics, logs, and traces.

Required monitoring areas include:

| Area              | What to monitor                                           |
| ----------------- | --------------------------------------------------------- |
| Connections       | Active, idle, waiting and total connections               |
| Query performance | Latency, slow queries, execution plans                    |
| Transactions      | Duration, failures, retries and long-running transactions |
| Locks             | Lock waits, deadlocks and contention                      |
| Storage           | Database size, table growth and index growth              |
| I/O               | Read/write activity and storage latency                   |
| Replication       | Lag, health and recovery status where applicable          |
| Migrations        | Duration, failures and schema-version compatibility       |
| Integrity         | Constraint violations and critical reconciliation checks  |
| Backups           | Completion, age, failures and restore-test evidence       |

Performance optimization must be based on measured workload and query plans.

Do not add indexes, replicas, caches, or specialized infrastructure without evaluating their actual benefits and operational costs.

## 17. Testing and Quality Requirements

Database changes must be validated through automated tests and controlled review.

### 17.1 Schema Tests

- Validate schema and migration consistency.
- Validate primary and foreign keys.
- Validate unique and check constraints.
- Validate required indexes.
- Validate migration execution from a clean database.
- Validate supported upgrade paths.

### 17.2 Ownership Tests

- Verify module ownership of tables and migrations.
- Verify private module data cannot be modified through undocumented access.
- Verify shared capabilities do not become alternate owners of business records.
- Verify Finance remains authoritative for financial records.

### 17.3 Tenant Isolation Tests

- Verify cross-tenant reads and writes are rejected.
- Verify relationship traversal cannot cross unauthorized tenant boundaries.
- Verify bulk operations validate every resource.
- Verify cache and search projections preserve tenant isolation.
- Verify background jobs revalidate tenant context and authorization.

### 17.4 Transaction and Concurrency Tests

- Verify atomic operations.
- Verify idempotent processing.
- Verify duplicate event handling.
- Verify concurrent updates and locking behaviour.
- Verify retry safety.
- Verify financial transaction integrity through Finance-owned tests.

### 17.5 Performance Tests

Test representative query patterns and data volumes.

Include:

- High-frequency reads.
- Write-heavy workloads.
- Tenant-scoped queries.
- Feed and listing pagination.
- Search and discovery queries.
- Messaging and notification workloads.
- Financial transaction paths.
- Background-job database activity.

### 17.6 Recovery Tests

Verify database restoration, migration compatibility, critical data integrity, and dependent object references in an isolated environment.

## 18. Initial Implementation Sequence

Implement the database architecture incrementally.

### Phase 1 — Database Foundation

- Confirm PostgreSQL version and hosting approach.
- Confirm ORM and migration tooling.
- Establish environment-specific database configuration.
- Establish secure connection management.
- Define naming and identifier conventions.
- Establish migration review and execution processes.
- Define ownership enforcement rules.

### Phase 2 — Platform Core Persistence

- Identity and authentication data.
- Roles and permissions data.
- Organization and tenancy data.
- Shared platform persistence where required.
- Audit and observability integration.

### Phase 3 — First Business Domain

- Select one business module.
- Implement its schema and migrations.
- Validate domain ownership.
- Validate tenant isolation.
- Test its APIs and transaction boundaries.
- Verify architecture enforcement.

### Phase 4 — Finance Foundation

- Establish Finance-owned persistence.
- Implement financial integrity controls.
- Validate ledger and transaction invariants.
- Establish reconciliation and recovery requirements.

### Phase 5 — Incremental Module Expansion

- Add business modules according to approved implementation priority.
- Introduce module-owned schemas and migrations.
- Add approved cross-module contracts.
- Add projections and asynchronous processing only when required.

### Phase 6 — Evidence-Based Optimization

- Profile database workload.
- Optimize queries and indexes.
- Review connection-pool pressure.
- Evaluate caching and read replicas.
- Evaluate partitioning or database separation only when measurements justify them.

## 19. Open Decisions

The following decisions must be resolved before production implementation:

| Decision                       | Current position                 | Required validation                                      |
| ------------------------------ | -------------------------------- | -------------------------------------------------------- |
| PostgreSQL hosting provider    | Not selected                     | Security, availability, recovery, performance and cost   |
| PostgreSQL version             | Not finalized                    | Provider support and extension compatibility             |
| ORM                            | Prisma is a documented candidate | Schema design, query behaviour and project compatibility |
| Migration tooling              | Prisma Migrate is a candidate    | Module ownership and safe deployment                     |
| Physical schema organization   | Not finalized                    | ORM compatibility and access-control requirements        |
| Database account strategy      | Least privilege required         | Runtime and operational access boundaries                |
| RLS adoption                   | Optional defense in depth        | Pooling, tenant context and policy testing               |
| Connection pool technology     | Not finalized                    | Hosting and driver compatibility                         |
| PgBouncer                      | Conditional                      | Aggregate connection pressure and compatibility          |
| Read replicas                  | Deferred                         | Measured read workload and consistency requirements      |
| Partitioning                   | Deferred                         | Table size and query evidence                            |
| Sharding                       | Deferred                         | Demonstrated limits of simpler approaches                |
| Backup frequency and retention | Not finalized                    | Approved RPO, RTO and cost                               |
| Database capacity              | Not finalized                    | Representative load and provider limits                  |

No open decision should be silently treated as an approved implementation choice.

## 20. Architecture Acceptance Criteria

This specification is ready for approval when:

1. PostgreSQL is established as the authoritative transactional database.
2. Module and platform-capability data ownership is explicit.
3. The initial database topology is simple and operationally manageable.
4. Cross-module private database access is prohibited.
5. Tenant isolation is addressed across database and application access paths.
6. Relational integrity and identifier conventions are documented.
7. Monetary values use exact numeric representations.
8. Transaction and cross-module consistency requirements are defined.
9. Migration ownership and deployment governance are established.
10. Database connections are bounded and managed across all runtimes.
11. Cache and projection data cannot replace authoritative records.
12. Partitioning and sharding remain evidence-based decisions.
13. Financial data integrity remains under Finance and Economy.
14. Backup and recovery requirements are integrated.
15. Database observability and automated tests are defined.
16. Open technology and provider decisions are clearly identified.
17. No production-readiness or capacity claim is made without implementation and test evidence.

---

**End of Specification**

**Approval:** Pending explicit review.\
**Implementation Status:** Not implemented or verified by this document.
