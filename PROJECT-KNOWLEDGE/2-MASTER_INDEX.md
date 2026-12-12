# Master Index

> The central navigation map for the project's documentation. Use this file to find the authoritative specification for a subject.

**Documentation root:** `PROJECT-KNOWLEDGE/`  
**Documentation version:** 2.1  
**Current phase:** Planning and architecture

## How to Use This Index

- Follow the links to open the relevant document.
- **Populated** means the file currently contains substantive content; it does not automatically mean the content is approved.
- **Placeholder** means the file exists but is currently empty.
- Do not implement a requirement solely because a filename appears in this index.
- Check [Project Status](3-PROJECT_STATUS.md) for the current content and approval state.
- If a required document is missing or a link is broken, report it instead of inventing a replacement path.

## Root Documents

| Document | Purpose | Current state |
|---|---|---|
| [Start Here](1-START_HERE.md) | Entry point, working rules, and reading order | Populated |
| [Master Index](2-MASTER_INDEX.md) | Complete documentation navigation | Populated |
| [Project Status](3-PROJECT_STATUS.md) | Verified documentation and project progress | Populated |
| [Project Overview](01-PROJECT-FOUNDATION/01-Project-Overview.md) | Product vision, scope, principles, and high-level architecture | Populated |

---

## AI Agent Instructions and Skills

| Resource | Purpose | Location |
|---|---|---|
| Repository instructions | Entry point and mandatory rules for compatible coding agents | [AGENTS.md](../AGENTS.md) |
| Project Knowledge Skill | Project context, authority rules, architecture invariants, and work verification | [SKILL.md](../.agents/skills/project-knowledge/SKILL.md) |
| Skill Creator | Guidelines for creating, reviewing, and evaluating reusable Agent Skills | [SKILL.md](../.agents/skills/skill-creator/SKILL.md) |

Agent Skill auto-discovery is host-dependent. See [Start Here](1-START_HERE.md) for usage guidance.

## 01 — Project Foundation

Product definition, vision, scope, requirements, business model, and user journeys.

| Document | Purpose | Current state |
|---|---|---|
| [Project Overview](01-PROJECT-FOUNDATION/01-Project-Overview.md) | Product-wide overview and approved high-level direction | Populated |
| [Vision and Scope](01-PROJECT-FOUNDATION/02-vision-and-scope.md) | Product vision, goals, boundaries, and exclusions | Populated — Draft |
| [Requirements](01-PROJECT-FOUNDATION/03-requirements.md) | Functional and non-functional requirements | Populated — Draft |
| [Business Model](01-PROJECT-FOUNDATION/04-business-model.md) | Revenue model, commercial rules, and economic principles | Populated — Draft |
| [User Journey](01-PROJECT-FOUNDATION/05-user-journey.md) | User categories, primary journeys, cross-module flows, and shared experience requirements | Populated — Draft |

## 02 — Project Architecture

System structure, technology choices, application layers, module boundaries, and capacity strategy.

| Document | Purpose | Current state |
|---|---|---|
| [System Architecture](02-PROJECT-ARCHITECTURE/01-system-architecture.md) | System context, major components, ownership boundaries, integration patterns, and architecture evolution | Populated — Draft |
| [Technology Stack](02-PROJECT-ARCHITECTURE/02-technology-stack.md) | Languages, frameworks, libraries, and technology decisions | Populated — Draft |
| [Infrastructure](02-PROJECT-ARCHITECTURE/03-infrastructure.md) | Hosting, environments, infrastructure topology, runtime, data services, operations, and recovery; proposes Cloudflare R2 for primary object storage | Populated — Draft |
| [Monorepo and Folder Tree](02-PROJECT-ARCHITECTURE/04-monorepo-and-folder-tree.md) | Repository organization, workspace boundaries, and folder structure | Placeholder |
| [Frontend Architecture](02-PROJECT-ARCHITECTURE/05-frontend-architecture.md) | Frontend application structure, routing, state, and UI boundaries | Placeholder |
| [Backend Architecture](02-PROJECT-ARCHITECTURE/06-backend-architecture.md) | Backend layers, modules, services, and API boundaries | Placeholder |
| [Platform Core](02-PROJECT-ARCHITECTURE/07-platform-core.md) | Shared kernel and platform-level capabilities | Placeholder |
| [Module Boundaries](02-PROJECT-ARCHITECTURE/08-module-boundaries.md) | Module ownership, dependencies, and integration rules | Placeholder |
| [Cross-Module Capabilities](02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md) | Shared capabilities across modules, including creator participation and monetization boundaries | Draft — architecture guidance |
| [Scalability and Capacity](02-PROJECT-ARCHITECTURE/09-scalability-and-capacity.md) | Workload modelling, scaling strategy, and capacity validation | Placeholder |

## 03 — Platform Core

Cross-cutting capabilities shared by the application and its business modules.

| Document | Purpose | Current state |
|---|---|---|
| [Authentication and Users](03-PLATFORM-CORE/01-authentication-and-users.md) | Identity, registration, sign-in, sessions, profiles, and account lifecycle | Populated — Draft |
| [Roles and Permissions](03-PLATFORM-CORE/02-roles-and-permissions.md) | Data-driven roles, permission catalog, scoped assignments, authorization enforcement, and privileged access | Populated — Draft |
| [Organization and Tenancy](03-PLATFORM-CORE/03-organization-and-tenancy.md) | Organizations, memberships, tenant boundaries, and hierarchy | Placeholder |
| [Messaging and Notifications](03-PLATFORM-CORE/04-messaging-and-notifications.md) | Shared communication infrastructure, notification preferences, and delivery services | Placeholder |
| [Search and Discovery](03-PLATFORM-CORE/05-search-and-discovery.md) | Global search, indexing, ranking, and discovery | Placeholder |
| [Media and Storage](03-PLATFORM-CORE/06-media-and-storage.md) | Uploads, processing, object storage, and media delivery | Placeholder |
| [Workflow and Automation](03-PLATFORM-CORE/07-workflow-and-automation.md) | Configurable workflows, triggers, and automation | Placeholder |
| [Shared Platform Services](03-PLATFORM-CORE/08-shared-platform-services.md) | Reusable platform services and shared contracts | Placeholder |

## 04 — Business Modules

Independent product domains. Each module must have clear ownership, permissions, data boundaries, and integration contracts.

| Document | Purpose | Current state |
|---|---|---|
| [Social](04-BUSINESS-MODULES/01-social.md) | Profiles, feeds, posts, connections, and social interactions | Placeholder |
| [Quiz](04-BUSINESS-MODULES/02-quiz.md) | Quizzes, assessments, scoring, and assessment rules | Placeholder |
| [Learning](04-BUSINESS-MODULES/11-learning.md) | Courses, lessons, learning paths, enrolment, progress, and credentials | Scope charter — Draft |
| [Forum](04-BUSINESS-MODULES/03-forum.md) | Topic-based discussions and community knowledge | Placeholder |
| [Blog](04-BUSINESS-MODULES/04-blog.md) | Publishing, articles, authorship, and editorial workflows | Placeholder |
| [Jobs](04-BUSINESS-MODULES/05-jobs.md) | Job listings, applications, employers, and recruitment workflows | Placeholder |
| [Freelance Marketplace](04-BUSINESS-MODULES/12-freelance-marketplace.md) | Client projects, freelancer services, proposals, contracts, delivery, and disputes | Scope charter — Draft |
| [Ads](04-BUSINESS-MODULES/06-ads.md) | Advertising products, campaigns, placements, and reporting | Placeholder |
| [Message](04-BUSINESS-MODULES/07-message.md) | User-facing direct and group conversations; may remain within Social until a separate module is justified | Placeholder |
| [E-commerce](04-BUSINESS-MODULES/08-ecommerce.md) | Catalogues, sellers, orders, payments, and marketplace workflows | Placeholder |
| [Stock Media](04-BUSINESS-MODULES/09-stock-media.md) | Creative digital assets, licensing, and asset marketplace | Placeholder |
| [Tools](04-BUSINESS-MODULES/10-tools.md) | Productivity and utility tools provided by the platform | Placeholder |

## 05 — Data and API

Data architecture, schemas, migrations, ownership, API contracts, events, and external integrations.

| Document | Purpose | Current state |
|---|---|---|
| [Database Architecture](05-DATA-AND-API/01-database-architecture.md) | Database topology, consistency, partitioning, and access patterns | Placeholder |
| [Database Schema](05-DATA-AND-API/02-database-schema.md) | Logical entities, relationships, constraints, and indexes | Placeholder |
| [Migration-Ready SQL](05-DATA-AND-API/03-migration-ready-sql.md) | Versioned SQL migrations and database change procedures | Placeholder |
| [Data Ownership and Integrity](05-DATA-AND-API/04-data-ownership-and-integrity.md) | Domain ownership, integrity rules, and data lifecycle | Placeholder |
| [API Standards and Contracts](05-DATA-AND-API/05-api-standards-and-contracts.md) | API conventions, schemas, versioning, and error contracts | Placeholder |
| [Event-Driven Architecture](05-DATA-AND-API/06-event-driven-architecture.md) | Domain events, delivery guarantees, and asynchronous integration | Placeholder |
| [External Integrations](05-DATA-AND-API/07-external-integrations.md) | Third-party providers, adapters, and integration controls | Placeholder |

## 06 — Finance and Economy

Financial records, wallets, payments, payouts, revenue allocation, rewards, and reconciliation.

| Document | Purpose | Current state |
|---|---|---|
| [Financial Architecture](06-FINANCE-AND-ECONOMY/01-financial-architecture.md) | Financial domain boundaries and accounting principles | Placeholder |
| [Ledger and Wallet](06-FINANCE-AND-ECONOMY/02-ledger-and-wallet.md) | Double-entry ledger, balances, wallet operations, and auditability | Placeholder |
| [Payments and Payouts](06-FINANCE-AND-ECONOMY/03-payments-and-payouts.md) | Payment collection, payout flows, provider integration, and controls | Placeholder |
| [Revenue and Commission](06-FINANCE-AND-ECONOMY/04-revenue-and-commission.md) | Revenue recognition, fees, commissions, and allocation rules | Placeholder |
| [Rewards and Incentives](06-FINANCE-AND-ECONOMY/05-rewards-and-incentives.md) | Evidence-based rewards, credits, incentives, and eligibility | Placeholder |
| [Financial Reconciliation](06-FINANCE-AND-ECONOMY/06-financial-reconciliation.md) | Reconciliation, settlement checks, exceptions, and reporting | Placeholder |

## 07 — Security and Admin

Security controls, privacy, abuse prevention, moderation, administration, advertising governance, and analytics.

| Document | Purpose | Current state |
|---|---|---|
| [Security Architecture](07-SECURITY-AND-ADMIN/01-security-architecture.md) | Security principles, threat modelling, trust boundaries, and technical controls | Populated — Draft |
| [Privacy and Compliance](07-SECURITY-AND-ADMIN/02-privacy-and-compliance.md) | Privacy principles, data rights, retention, and compliance planning | Placeholder |
| [Fraud and Abuse Prevention](07-SECURITY-AND-ADMIN/03-fraud-and-abuse-prevention.md) | Risk controls, abuse detection, and investigation workflows | Placeholder |
| [Moderation and Governance](07-SECURITY-AND-ADMIN/04-moderation-and-governance.md) | Content policies, moderation operations, and governance | Placeholder |
| [Admin Panel](07-SECURITY-AND-ADMIN/05-admin-panel.md) | Administrative capabilities, access boundaries, and audit trails | Placeholder |
| [Advertising System](07-SECURITY-AND-ADMIN/06-advertising-system.md) | Advertising operations, controls, and advertiser workflows | Placeholder |
| [Analytics and Reporting](07-SECURITY-AND-ADMIN/07-analytics-and-reporting.md) | Product, operational, and business analytics | Placeholder |

## 08 — Infrastructure and DevOps

Runtime, caching, queues, networking, delivery pipelines, observability, recovery, and performance.

| Document | Purpose | Current state |
|---|---|---|
| [Server and Runtime](08-INFRASTRUCTURE-AND-DEVOPS/01-server-and-runtime.md) | Runtime environments, compute, and application hosting | Populated — Draft |
| [Caching and Queues](08-INFRASTRUCTURE-AND-DEVOPS/02-caching-and-queues.md) | Caching, background jobs, queues, and workload isolation | Populated — Draft |
| [Networking and CDN](08-INFRASTRUCTURE-AND-DEVOPS/03-networking-and-cdn.md) | Network boundaries, edge delivery, DNS, CDN, and origin protection | Populated — Draft |
| [Deployment and CI/CD](08-INFRASTRUCTURE-AND-DEVOPS/04-deployment-and-ci-cd.md) | Build, test, release, deployment, and rollback pipelines | Placeholder |
| [Monitoring and Observability](08-INFRASTRUCTURE-AND-DEVOPS/05-monitoring-and-observability.md) | Logs, metrics, traces, alerts, and operational visibility | Placeholder |
| [Backup and Disaster Recovery](08-INFRASTRUCTURE-AND-DEVOPS/06-backup-and-disaster-recovery.md) | Data protection, backup security, restore procedures, recovery testing, and disaster recovery | Populated — Draft |
| [Performance and Optimization](08-INFRASTRUCTURE-AND-DEVOPS/07-performance-and-optimization.md) | Profiling, performance budgets, and optimization practices | Placeholder |

## 09 — Engineering Standards

Shared conventions for documentation, code, configuration, architecture, testing, quality, and decisions.

| Document | Purpose | Current state |
|---|---|---|
| [Documentation Conventions](09-ENGINEERING-STANDARDS/01-documentation-conventions.md) | Document structure, metadata, status, and writing rules | Placeholder |
| [Coding Standards](09-ENGINEERING-STANDARDS/02-coding-standards.md) | Code style, maintainability, and implementation rules | Placeholder |
| [Naming and Configuration](09-ENGINEERING-STANDARDS/03-naming-and-configuration.md) | Naming, environment variables, and configuration management | Placeholder |
| [Ports and Adapters](09-ENGINEERING-STANDARDS/04-ports-and-adapters.md) | Dependency direction and adapter boundaries | Placeholder |
| [Testing Strategy](09-ENGINEERING-STANDARDS/05-testing-strategy.md) | Unit, integration, contract, end-to-end, and load testing | Placeholder |
| [Code Quality and Security Gates](09-ENGINEERING-STANDARDS/06-code-quality-and-security-gates.md) | Automated quality checks and merge-blocking security gates | Placeholder |
| [Architecture Decision Records](09-ENGINEERING-STANDARDS/07-architecture-decision-records.md) | Recording, reviewing, and superseding architectural decisions | Placeholder |

## 10 — Implementation

Execution planning, implementation sequencing, route and module mapping, acceptance, release, and AI/developer guidance.

| Document | Purpose | Current state |
|---|---|---|
| [Development Roadmap](10-IMPLEMENTATION/01-development-roadmap.md) | Phases, milestones, and delivery outcomes | Placeholder |
| [Implementation Order](10-IMPLEMENTATION/02-implementation-order.md) | Dependency-aware build sequence | Placeholder |
| [Folder and File Implementation Map](10-IMPLEMENTATION/03-folder-and-file-implementation-map.md) | Planned source-code structure and file responsibilities | Placeholder |
| [Page and Route Catalog](10-IMPLEMENTATION/04-page-and-route-catalog.md) | Application pages, routes, and access requirements | Placeholder |
| [Module Implementation Specifications](10-IMPLEMENTATION/05-module-implementation-specifications.md) | Module-level build specifications and implementation contracts | Placeholder |
| [API and Database Matrix](10-IMPLEMENTATION/06-api-and-database-matrix.md) | Mapping of endpoints, data ownership, and persistence | Placeholder |
| [Acceptance Criteria](10-IMPLEMENTATION/07-acceptance-criteria.md) | Verifiable completion criteria for deliverables | Placeholder |
| [Deployment and Release Plan](10-IMPLEMENTATION/08-deployment-and-release-plan.md) | Release readiness, environments, and rollout strategy | Placeholder |
| [Risk and Limitations](10-IMPLEMENTATION/09-risk-and-limitations.md) | Known risks, constraints, assumptions, and mitigations | Placeholder |
| [AI and Developer Instructions](10-IMPLEMENTATION/10-ai-developer-instructions.md) | Operational instructions for AI agents and human developers | Placeholder |

---

## Document Maintenance Rules

1. Keep file names and paths synchronized with the repository.
2. Update this index whenever a document is added, renamed, moved, or removed.
3. Update the status label when a document changes state.
4. Keep shared messaging/notification infrastructure separate from ownership of user-facing conversations; do not duplicate message delivery or notification logic.
5. Treat Learning and Freelance Marketplace scope charters as drafts until their full specifications are reviewed and approved.
6. Do not mark a document Approved until it has been reviewed and explicitly accepted.
7. Keep detailed requirements in their owning documents; this index is for navigation, not a duplicate specification.
8. Record significant architectural changes in the Architecture Decision Records document when that process is established.

**Related navigation:** [Start Here](1-START_HERE.md) · [Project Status](3-PROJECT_STATUS.md) · [Project Overview](01-PROJECT-FOUNDATION/01-Project-Overview.md)
