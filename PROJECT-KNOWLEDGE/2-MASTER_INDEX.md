# Master Index

> The central navigation map for the project's documentation. Use this file to find the authoritative specification for a subject.

**Documentation root:** `PROJECT-KNOWLEDGE/`  
**Documentation version:** 3.4  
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
| [Platform Core](02-PROJECT-ARCHITECTURE/07-platform-core.md) | Platform kernel, application shell, shared capability ownership, module registry, dependency boundaries, and integration governance | Populated — Draft |
| [Module Boundaries](02-PROJECT-ARCHITECTURE/08-module-boundaries.md) | Module ownership, dependencies, and integration rules | Placeholder |
| [Cross-Module Capabilities](02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md) | Shared capabilities across modules, including creator participation and monetization boundaries | Draft — architecture guidance |
| [Scalability and Capacity](02-PROJECT-ARCHITECTURE/09-scalability-and-capacity.md) | Workload modelling, scaling strategy, and capacity validation | Placeholder |

## 03 — Platform Core

Cross-cutting capabilities shared by the application and its business modules.

| Document | Purpose | Current state |
|---|---|---|
| [Authentication and Users](03-PLATFORM-CORE/01-authentication-and-users.md) | Identity, registration, sign-in, sessions, profiles, and account lifecycle | Populated — Draft |
| [Roles and Permissions](03-PLATFORM-CORE/02-roles-and-permissions.md) | Data-driven roles, permission catalog, scoped assignments, authorization enforcement, and privileged access | Populated — Draft |
| [Organization and Tenancy](03-PLATFORM-CORE/03-organization-and-tenancy.md) | Tenant isolation, organizations, memberships, hierarchy, teams, invitations, and tenant context | Populated — Draft |
| [Notification System](03-PLATFORM-CORE/04-notification-system.md) | Independent shared capability; centralized inbox, dynamic module/event integration, preferences, channel orchestration, reliability, and privacy boundaries | Populated — Draft |
| [Search and Discovery](03-PLATFORM-CORE/05-search-and-discovery.md) | Independent shared capability; dynamic provider integration, authorized global and module search, indexing projections, filters, ranking, and discovery | Populated — Draft |
| [Media and Storage](03-PLATFORM-CORE/06-media-and-storage.md) | Independent shared capability; dynamic upload policies, private object storage, validation, processing, derivatives, authorization-aware delivery, retention, and provider adapters | Populated — Draft |
| [Workflow and Automation](03-PLATFORM-CORE/07-workflow-and-automation.md) | Independent shared capability; versioned workflow definitions, registered triggers/actions, approvals, human tasks, safe rules, execution reliability, and dynamic module integration | Populated — Draft |
| [Shared Platform Services](03-PLATFORM-CORE/08-shared-platform-services.md) | Independent shared capability; service governance, configuration, feature rollout, audit capture, localization, common reference data, and reusable contracts | Populated — Draft |
| [Messaging System](03-PLATFORM-CORE/09-messaging-system.md) | Independent shared messaging capability; context-bound conversations and message history reusable by any registered module | Populated — Draft |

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
| [Data Ownership and Integrity](05-DATA-AND-API/04-data-ownership-and-integrity.md) | Data ownership, integrity constraints, and lifecycle rules | Placeholder |
| [API Standards and Contracts](05-DATA-AND-API/05-api-standards-and-contracts.md) | API conventions, validation, versioning, and error contracts | Placeholder |
| [Event Architecture](05-DATA-AND-API/06-event-architecture.md) | Domain events, delivery guarantees, retries, and compatibility | Placeholder |
| [External Integrations](05-DATA-AND-API/07-external-integrations.md) | Provider adapters, credentials, webhooks, and integration lifecycle | Placeholder |

## 06 — Finance and Economy

Financial records, commercial flows, revenue, rewards, and reconciliation.

| Document | Purpose | Current state |
|---|---|---|
| [Financial Architecture](06-FINANCE-AND-ECONOMY/01-financial-architecture.md) | Finance domain boundaries, money movement, and financial controls | Placeholder |
| [Ledger and Wallet](06-FINANCE-AND-ECONOMY/02-ledger-and-wallet.md) | Double-entry ledger, wallet accounting, balances, and transaction integrity | Placeholder |
| [Payments and Payouts](06-FINANCE-AND-ECONOMY/03-payments-and-payouts.md) | Payment collection, refunds, disbursements, and payout workflows | Placeholder |
| [Revenue and Commission](06-FINANCE-AND-ECONOMY/04-revenue-and-commission.md) | Revenue attribution, commission rules, and allocation | Placeholder |
| [Rewards and Incentives](06-FINANCE-AND-ECONOMY/05-rewards-and-incentives.md) | Funded rewards, credits, incentives, and eligibility controls | Placeholder |
| [Reconciliation and Financial Controls](06-FINANCE-AND-ECONOMY/06-reconciliation-and-financial-controls.md) | Reconciliation, audit, disputes, and financial control procedures | Placeholder |

## 07 — Security and Admin

Security, privacy, fraud, moderation, platform administration, advertising governance, and analytics.

| Document | Purpose | Current state |
|---|---|---|
| [Security Architecture](07-SECURITY-AND-ADMIN/01-security-architecture.md) | Threat model, application and infrastructure security, access controls, and verification | Populated — Draft |
| [Privacy and Data Lifecycle](07-SECURITY-AND-ADMIN/02-privacy-and-data-lifecycle.md) | Privacy, consent, retention, export, correction, and deletion | Placeholder |
| [Fraud Prevention and Risk](07-SECURITY-AND-ADMIN/03-fraud-prevention-and-risk.md) | Abuse, fraud detection, risk controls, and escalation | Placeholder |
| [Moderation and Trust](07-SECURITY-AND-ADMIN/04-moderation-and-trust.md) | Content moderation, reporting, appeals, and trust workflows | Placeholder |
| [Admin and Operations](07-SECURITY-AND-ADMIN/05-admin-and-operations.md) | Platform administration, support, approvals, and operational governance | Placeholder |
| [Advertising Governance](07-SECURITY-AND-ADMIN/06-advertising-governance.md) | Advertising policy, review, safety, and compliance controls | Placeholder |
| [Analytics and Reporting](07-SECURITY-AND-ADMIN/07-analytics-and-reporting.md) | Metrics, reporting access, privacy, and analytics governance | Placeholder |

## 08 — Infrastructure and DevOps

Runtime, networking, deployment, observability, recovery, and operational reliability.

| Document | Purpose | Current state |
|---|---|---|
| [Server and Runtime](08-INFRASTRUCTURE-AND-DEVOPS/01-server-and-runtime.md) | Compute, application runtime, environments, and deployment topology | Populated — Draft |
| [Caching and Queues](08-INFRASTRUCTURE-AND-DEVOPS/02-caching-and-queues.md) | Cache policy, background jobs, queues, retries, and event delivery | Populated — Draft |
| [Networking and CDN](08-INFRASTRUCTURE-AND-DEVOPS/03-networking-and-cdn.md) | DNS, network boundaries, CDN, TLS, and edge protection | Populated — Draft |
| [Deployment and CI/CD](08-INFRASTRUCTURE-AND-DEVOPS/04-deployment-and-ci-cd.md) | Build, test, release, deployment, rollback, and CI/CD security | Populated — Draft |
| [Monitoring and Observability](08-INFRASTRUCTURE-AND-DEVOPS/05-monitoring-and-observability.md) | Telemetry, logs, metrics, traces, dashboards, SLOs, alerts, and operational visibility | Populated — Draft |
| [Backup and Disaster Recovery](08-INFRASTRUCTURE-AND-DEVOPS/06-backup-and-disaster-recovery.md) | Backup, restore, recovery objectives, and disaster testing | Populated — Draft |
| [Performance and Optimization](08-INFRASTRUCTURE-AND-DEVOPS/07-performance-and-optimization.md) | Frontend, backend, database, media, and infrastructure performance measurement, optimization, testing, and regression prevention | Populated — Draft |
| [Infrastructure Security and Hardening](08-INFRASTRUCTURE-AND-DEVOPS/08-infrastructure-security-and-hardening.md) | Infrastructure security baselines, privileged access, host and runtime hardening, vulnerability management, and configuration validation | Populated — Draft |

## 09 — Engineering Standards

Development conventions, architecture governance, testing, and quality controls.

| Document | Purpose | Current state |
|---|---|---|
| [Documentation Standards](09-ENGINEERING-STANDARDS/01-documentation-standards.md) | Documentation structure, writing, ownership, and review | Placeholder |
| [Coding Standards](09-ENGINEERING-STANDARDS/02-coding-standards.md) | Language conventions, maintainability, and secure coding | Placeholder |
| [Naming Conventions](09-ENGINEERING-STANDARDS/03-naming-conventions.md) | Naming rules for code, files, modules, and APIs | Placeholder |
| [Architecture Governance](09-ENGINEERING-STANDARDS/04-architecture-governance.md) | Design review, boundaries, and technical decisions | Placeholder |
| [Testing Strategy](09-ENGINEERING-STANDARDS/05-testing-strategy.md) | Unit, integration, contract, and end-to-end testing | Placeholder |
| [Code Quality and Security Gates](09-ENGINEERING-STANDARDS/06-code-quality-and-security-gates.md) | Static analysis, security scanning, and CI quality gates | Placeholder |
| [Architecture Decision Records](09-ENGINEERING-STANDARDS/07-architecture-decision-records.md) | Recording, reviewing, and superseding architecture decisions | Placeholder |

## 10 — Implementation

Delivery planning, implementation maps, and release readiness.

| Document | Purpose | Current state |
|---|---|---|
| [Product Roadmap](10-IMPLEMENTATION/01-product-roadmap.md) | Phases, milestones, dependencies, and delivery sequencing | Placeholder |
| [Implementation Plan](10-IMPLEMENTATION/02-implementation-plan.md) | Work breakdown, dependencies, and execution order | Placeholder |
| [Source Code Structure](10-IMPLEMENTATION/03-source-code-structure.md) | Concrete source tree and workspace mapping | Placeholder |
| [Frontend Routes and Pages](10-IMPLEMENTATION/04-frontend-routes-and-pages.md) | Page inventory, route rules, and navigation map | Placeholder |
| [Module Implementation Specifications](10-IMPLEMENTATION/05-module-implementation-specifications.md) | Module-level implementation contracts and checklists | Placeholder |
| [API and Database Mapping](10-IMPLEMENTATION/06-api-and-database-mapping.md) | Mapping of contracts to data structures and ownership | Placeholder |
| [Acceptance and Release Criteria](10-IMPLEMENTATION/07-acceptance-and-release-criteria.md) | Release gates and measurable acceptance | Placeholder |
| [Risks and Dependencies](10-IMPLEMENTATION/08-risks-and-dependencies.md) | Delivery risks, assumptions, and external dependencies | Placeholder |
| [Release and Operations Runbook](10-IMPLEMENTATION/09-release-and-operations-runbook.md) | Operational procedures and release checklists | Placeholder |
| [AI and Developer Instructions](10-IMPLEMENTATION/10-ai-and-developer-instructions.md) | Execution guidance for developers and AI agents | Placeholder |

---

**Navigation:** [Start Here](1-START_HERE.md) · [Project Status](3-PROJECT_STATUS.md)
