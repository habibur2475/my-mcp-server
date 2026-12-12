# Start Here

> The entry point for every human contributor, AI assistant, and developer working on this project.

**Project:** Unified Digital Ecosystem  
**Documentation root:** `PROJECT-KNOWLEDGE/`  
**Current phase:** Planning and architecture  
**Documentation version:** 3.2

---

## 1. What This Project Is

This project aims to build one connected digital ecosystem for social interaction, communication, learning, knowledge sharing, career development, jobs, freelancing, creator activity, digital commerce, creative digital assets, and productivity.

The product is intended to provide one account and one coherent application experience across independently governed business modules.

The approved high-level product and architecture reference is:

- [Project Overview](01-PROJECT-FOUNDATION/01-Project-Overview.md)

Read that document before proposing product features, architecture changes, or implementation work.

## 2. AI Agent Instructions and Skills

Repository-level AI instructions are in [AGENTS.md](../AGENTS.md). Compatible AI agents should read it before substantive work.

Reusable project skills are stored under `.agents/skills/`:

- [Project Knowledge Skill](../.agents/skills/project-knowledge/SKILL.md) — project context, source-of-truth rules, documentation workflow, architecture invariants, and verification.
- [Skill Creator](../.agents/skills/skill-creator/SKILL.md) — creating, reviewing, improving, and evaluating reusable Agent Skills.

Skill discovery depends on the AI product and agent host. These files do not guarantee automatic support in every AI tool. If a host does not load skills automatically, read the relevant `SKILL.md` directly.

## 3. Read the Documentation in This Order

1. [Project Overview](01-PROJECT-FOUNDATION/01-Project-Overview.md) — understand the product, principles, scope, and high-level architecture.
2. [Vision and Scope](01-PROJECT-FOUNDATION/02-vision-and-scope.md) — understand product goals, boundaries, and exclusions.
3. [Requirements](01-PROJECT-FOUNDATION/03-requirements.md) — review the functional and non-functional requirements.
4. [Business Model](01-PROJECT-FOUNDATION/04-business-model.md) — understand revenue streams, commercial rules, and financial principles.
5. [User Journey](01-PROJECT-FOUNDATION/05-user-journey.md) — understand user categories, primary journeys, cross-module flows, and shared experience requirements.
6. [System Architecture](02-PROJECT-ARCHITECTURE/01-system-architecture.md) — understand the system layers, module boundaries, integration principles, and architecture evolution strategy.
7. [Technology Stack](02-PROJECT-ARCHITECTURE/02-technology-stack.md) — understand the selected languages, frameworks, data technologies, and cross-language service strategy.
8. [Platform Core Architecture](02-PROJECT-ARCHITECTURE/07-platform-core.md) — understand the platform kernel, application shell, shared capability ownership, module registry, dependency boundaries, and integration governance. This specification is Draft and not approved.
9. [Security Architecture](07-SECURITY-AND-ADMIN/01-security-architecture.md) — understand the security principles, threat model, trust boundaries, access controls, and verification requirements. This specification is Draft and not approved.
10. [Authentication and Users](03-PLATFORM-CORE/01-authentication-and-users.md) — understand identity, registration, authentication, account recovery, sessions, profiles, and account lifecycle. This specification is Draft and not approved.
11. [Organization and Tenancy](03-PLATFORM-CORE/03-organization-and-tenancy.md) — understand tenant isolation, organizations, organizational hierarchy, teams, memberships, invitations, and tenant context. This specification is Draft and not approved.
12. [Roles and Permissions](03-PLATFORM-CORE/02-roles-and-permissions.md) — understand roles, permissions, scoped assignments, authorization decisions, module permissions, and privileged access. This specification is Draft and not approved.
13. [Notification System](03-PLATFORM-CORE/04-notification-system.md) — understand the independent shared notification capability, centralized inbox, dynamic module/event integration, preferences, channel orchestration, reliability, and privacy boundaries. This specification is Draft and not approved.
14. [Messaging System](03-PLATFORM-CORE/09-messaging-system.md) — understand the independent shared, context-bound messaging capability used by business modules, including conversation isolation, module integration, message history, and its event-based integration with Notification System. This specification is Draft and not approved.
15. [Search and Discovery](03-PLATFORM-CORE/05-search-and-discovery.md) — understand dynamic cross-module search providers, authorization-aware retrieval, search projections, filters, ranking, and discovery. This specification is Draft and not approved.
16. [Media and Storage](03-PLATFORM-CORE/06-media-and-storage.md) — understand dynamic upload policies, private object storage, validation, processing, derivatives, authorization-aware delivery, retention, and provider adapters. This specification is Draft and not approved.
17. [Workflow and Automation](03-PLATFORM-CORE/07-workflow-and-automation.md) — understand reusable workflow definitions, triggers, rules, approvals, registered actions, execution reliability, and dynamic module integration. This specification is Draft and not approved.
18. [Shared Platform Services](03-PLATFORM-CORE/08-shared-platform-services.md) — understand reusable service contracts, configuration, feature rollout, audit capture, localization, common reference data, and shared-service governance. This specification is Draft and not approved.
19. [Infrastructure](02-PROJECT-ARCHITECTURE/03-infrastructure.md) — understand the proposed hosting and runtime design, including Cloudflare R2 as the proposed primary object storage; application hosting remains undecided.
20. [Backup and Disaster Recovery](08-INFRASTRUCTURE-AND-DEVOPS/06-backup-and-disaster-recovery.md) — understand backup protection, restore procedures, recovery objectives, and recovery testing.
21. [Caching and Queues](08-INFRASTRUCTURE-AND-DEVOPS/02-caching-and-queues.md) — understand cache boundaries, background jobs, queue reliability, retries, and event delivery.
22. [Networking and CDN](08-INFRASTRUCTURE-AND-DEVOPS/03-networking-and-cdn.md) — understand DNS, network boundaries, CDN, TLS, and edge protection.
23. [Deployment and CI/CD](08-INFRASTRUCTURE-AND-DEVOPS/04-deployment-and-ci-cd.md) — understand build validation, release controls, deployment, rollback, and CI/CD security. This specification is Draft and not approved.
24. [Monitoring and Observability](08-INFRASTRUCTURE-AND-DEVOPS/05-monitoring-and-observability.md) — understand logs, metrics, tracing, dashboards, SLOs, alerting, and operational visibility. This specification is Draft and not approved.
25. [Performance and Optimization](08-INFRASTRUCTURE-AND-DEVOPS/07-performance-and-optimization.md) — understand performance measurement, frontend/backend/database optimization, performance testing, and regression prevention. This specification is Draft and not approved.
26. [Infrastructure Security and Hardening](08-INFRASTRUCTURE-AND-DEVOPS/08-infrastructure-security-and-hardening.md) — understand infrastructure security baselines, privileged access, runtime hardening, vulnerability management, and configuration validation. This specification is Draft and not approved.
27. [Master Index](2-MASTER_INDEX.md) — locate the relevant specification and understand the complete documentation map.
28. The relevant domain or technical specification — read the whole file and its dependencies before changing it.
29. [Project Status](3-PROJECT_STATUS.md) — check what is approved, drafted, pending, or not started.
Do not treat an empty placeholder file as an approved specification.

## 4. Documentation Authority

Use the following authority order when information appears inconsistent:

1. Explicitly approved decisions recorded in the relevant project document.
2. The current [Project Overview](01-PROJECT-FOUNDATION/01-Project-Overview.md) for product-wide principles and high-level architecture.
3. The latest approved domain-specific specification for that domain.
4. Approved Architecture Decision Records (ADRs), once that document set is established.
5. Drafts, proposals, comments, and AI-generated suggestions.

A lower-authority source must not silently override a higher-authority decision. If two approved documents conflict, stop and raise the conflict for resolution. Do not guess.

## 5. Mandatory Working Rules

### Before making a change

- Inspect the existing document, related documents, and current repository structure.
- Identify the exact requirement and the files affected.
- Reuse established terminology, naming, architecture, and formatting.
- Check whether the requested change conflicts with an approved decision.
- Ask one precise question if a missing decision blocks correct work.

### While making a change

- Stay within the requested scope.
- Prefer the simplest design that satisfies the documented requirements.
- Keep responsibilities separated and avoid duplicated business logic.
- Do not introduce speculative services, infrastructure, dependencies, or abstractions.
- Do not invent requirements, APIs, database fields, metrics, costs, legal conclusions, or implementation status.
- Keep secrets, credentials, private keys, and personal data out of source control.
- Treat user input and external data as untrusted; validate inputs and enforce authorization on the server.

### Before declaring work complete

- Review the complete changed content.
- Check internal links, file paths, terminology, and cross-document consistency.
- Verify technical claims and distinguish confirmed decisions from proposals.
- Run relevant tests or validation when implementation exists.
- Report what changed, what was verified, and any remaining limitation.
- Never claim that a feature, test, deployment, or capacity target is complete without evidence.

## 6. Architecture Principles That Must Be Preserved

- Build a modular monolith first; extract services only when evidence justifies it.
- Keep the application shell independent of business-module logic.
- Keep the platform kernel small and stable.
- Give each business module clear ownership of its domain logic and data.
- Integrate modules through defined application interfaces, APIs, and domain events—not direct cross-module database access.
- Enforce authorization at the backend even when navigation or UI elements are hidden.
- Make module availability and navigation metadata-driven without allowing database configuration to execute arbitrary code.
- Treat the financial ledger as the authoritative record for financial transactions.
- Design for security, privacy, accessibility, observability, and maintainability from the beginning.
- Treat the long-term concurrency objective as a capacity-planning target that requires workload modelling and load testing, not as a guaranteed capability.

## 7. How to Add or Update a Specification

A specification should normally cover the sections relevant to its subject:

1. Purpose and scope
2. Terminology and assumptions
3. Actors, roles, and permissions
4. Functional requirements
5. Business rules and validation
6. User journeys and interface behaviour
7. Data ownership and data model
8. APIs and integration contracts
9. Events and background processing
10. Security, privacy, and abuse cases
11. Failure handling and observability
12. Testing and acceptance criteria
13. Dependencies, open questions, and decisions

Do not force irrelevant sections into a document. Keep each specification focused and link to shared standards instead of copying them.

### Cross-cutting completeness checks

Where relevant, specifications must explicitly address:

- Accessibility, responsive behaviour, localization, time zones, and regional formats.
- SEO, public/private content visibility, metadata, and share previews.
- Consent, privacy settings, data export, correction, retention, and deletion.
- Billing, subscriptions, entitlements, refunds, disputes, tax responsibilities, and financial reconciliation.
- Customer support, user reporting, appeals, service status, and incident communication.
- Abuse prevention, moderation, auditability, rate limits, and operational controls.
- Notifications, email/SMS/push preferences, delivery failures, and retry behaviour.
- Backup, restore, business continuity, disaster recovery, and measurable service objectives.

These are coverage requirements, not a decision to build every capability in the first release.

## 8. Status Labels

Use these labels consistently in documentation and project tracking:

| Status | Meaning |
|---|---|
| Not Started | Work has not begun. |
| Planned | Work is identified but not yet drafted. |
| Draft | Content exists but has not been approved. |
| In Review | Content is being checked. |
| Approved | The responsible project owner has approved the content. |
| In Progress | Implementation or execution has started. |
| Blocked | Work cannot proceed until a dependency or decision is resolved. |
| Completed | Acceptance criteria have been met and completion has been verified. |
| Deprecated | The item should no longer be used; a replacement or migration path should be identified. |

A file existing in GitHub does not mean its content is approved or implemented.

## 9. Main Navigation

- [Master Index](2-MASTER_INDEX.md)
- [Project Status](3-PROJECT_STATUS.md)
- [Project Overview](01-PROJECT-FOUNDATION/01-Project-Overview.md)

## 10. Important Current-State Note

The repository contains three populated root guidance documents, five populated Project Foundation documents, two populated business-module documents (Learning and Freelance Marketplace scope charters), five populated architecture documents, nine populated Platform Core specifications (Authentication and Users; Roles and Permissions; Organization and Tenancy; Notification System; Messaging System; Search and Discovery; Media and Storage; Workflow and Automation; Shared Platform Services), one populated Security and Admin specification (Security Architecture), and eight populated Infrastructure and DevOps specifications (Server and Runtime; Caching and Queues; Networking and CDN; Deployment and CI/CD; Monitoring and Observability; Backup and Disaster Recovery; Performance and Optimization; Infrastructure Security and Hardening). These substantive draft documents are not approved specifications. The remaining 50 category specification files are empty placeholders. See [Project Status](3-PROJECT_STATUS.md) for the verified inventory.

---

**Working principle:** Read first. Confirm decisions. Make the smallest correct change. Verify before reporting completion.
