# System Architecture

## Proposed direction
Nx monorepo; begin with a modular monolith and explicit bounded contexts; extract services only when measured scaling, ownership, release or reliability needs justify the operational cost.

## Logical layers
Experience (web/PWA/admin) → application/use cases → domain modules → infrastructure (database, cache, queues, storage, providers).

## Principles
- Clear module ownership and dependency direction.
- Stable API/event contracts.
- No ungoverned cross-module database writes.
- Financial operations are auditable and transactionally safe.
- Security, privacy, observability, accessibility and recovery are foundational.
- Start simple; validate with workload measurements.

## Required diagrams
System context, containers, module dependencies, data flow, trust boundaries and deployment topology.

## TBD
Approved runtime topology, service boundaries, hosting, database topology, SLOs and extraction triggers.