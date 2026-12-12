# Master Index

English documentation translated and organized from the living [Google Docs source, PROJECT_CONTEXT.md Version 4.2](https://docs.google.com/document/d/1ZwWcMNTSsKBsaYClDsspJM9d9GQLNaWj7BirE1ADqxM/edit). The current section-by-section review uses the uploaded `Documentation v4.0 (1).pdf` (117 pages; internal title/version v4.2); the checked-in `Documentation v4.0.docx` is an earlier reference snapshot. The live Google Docs contents were not independently fetched during this pass.

> **Reconciliation status:** The structural baseline is documented, but overall implementation readiness remains PARTIAL. See [Documentation Readiness](DOCUMENTATION-READINESS.md) and [Source Reconciliation Report](00-SOURCE-RECONCILIATION.md). Presence in this index does not mean a requirement is approved, implemented or tested.

## Developer Handoff

- [Developer Production Readiness Handoff](09-IMPLEMENTATION-CLOSURE/03-developer-production-readiness-handoff.md) — remaining Prisma, Cloud SQL, ownership, index, sharding, staging, recovery and approval tasks.

## Readiness and Audit
- [Source Section-by-Section Closure Register](00-SOURCE-SECTION-CLOSURE.md)
- [Product, Technical and Launch Decision Register](DECISION-REGISTER.md)
- [Documentation Completion and Implementation Readiness](DOCUMENTATION-READINESS.md)
- [Source-to-GitHub Reconciliation Report](00-SOURCE-RECONCILIATION.md)
- [Implementation Closure Pack — Decisions and Approval Records](09-IMPLEMENTATION-CLOSURE/01-decisions-and-approval-pack.md)
- [Acceptance and Evidence Matrix](09-IMPLEMENTATION-CLOSURE/02-acceptance-and-evidence-matrix.md)

## 01 — Foundation
- [01. Project Overview](01-FOUNDATION/01-project-overview.md)
- [02. Design Principles](01-FOUNDATION/02-design-principles.md)

## 02 — Architecture
- [03–04. Technology Stack and High-Level Architecture](02-ARCHITECTURE/01-technology-stack-and-architecture.md)
- [05. Monorepo Structure](02-ARCHITECTURE/02-monorepo-structure.md)
- [Domain Boundaries and Data Ownership](02-ARCHITECTURE/03-domain-boundaries-and-ownership.md)

## 03 — Platform Experience
- [06. UI Shell](03-PLATFORM-EXPERIENCE/01-ui-shell.md)
- [07. Platform Core](03-PLATFORM-EXPERIENCE/02-platform-core.md)

## 04 — Product Modules
- [08–10. Social, Quiz and Forum](04-MODULES/01-social-quiz-forum.md)
- [11–12. E-Commerce and Jobs](04-MODULES/02-ecommerce-jobs.md)
- [13–15. Stock Media, Tools and Blog](04-MODULES/03-stock-media-tools-blog.md)
- [Trust & Safety, Moderation and Appeals Specification](04-MODULES/05-trust-safety-moderation-and-appeals.md)
- [37.10–37.11. Organization, HRMS and LMS Conditional Workflows](04-MODULES/04-organization-hrms-lms-conditional-workflows.md)

## 05 — Data and Engineering
- [16. PostgreSQL Database Design](05-DATA-ENGINEERING/01-postgresql-database-design.md)
- [16.5–16.11. Canonical PostgreSQL Table Catalog](05-DATA-ENGINEERING/03-canonical-table-catalog.md)
- [16.3–37.2. Table-Level Schema Specification Register](05-DATA-ENGINEERING/06-table-level-schema-specification-register.md)
- [27–28, 37.8–37.9. Wallet, Finance and Revenue Controls](05-DATA-ENGINEERING/07-wallet-finance-and-revenue-controls.md)
- [PostgreSQL Foundation Migration — 10 tables](../apps/api/prisma/migrations/20261212000100_platform_foundation/migration.sql)
- [PostgreSQL Domain Catalog Migration — 142 tables](../apps/api/prisma/migrations/20261212000200_domain_catalog/migration.sql)
- [PostgreSQL Migration Tests](../apps/api/prisma/tests/0001_platform_foundation.test.sql)
- [OpenAPI 3.1 Core API Contract](../packages/contracts/openapi/openapi.yaml)
- [CloudEvents JSON Schemas](../packages/contracts/events/platform-events.schema.json)
- [17–23. Runtime, API, Security, Performance, Testing, DevOps and i18n](05-DATA-ENGINEERING/02-runtime-api-security-performance-devops.md)

## 06 — Platform Systems
- [24–26. Ports & Adapters, Module Lifecycle and Ecosystem](06-PLATFORM-SYSTEMS/01-ports-modules-ecosystem.md)
- [27–28. Revenue, Freemium and Economy](06-PLATFORM-SYSTEMS/02-revenue-wallet-economy.md)
- [29–33. Roles, Navigation, Branding, Ads and Additional Systems](06-PLATFORM-SYSTEMS/03-roles-navigation-branding-ads-additional.md)
- [29. Permission Catalogue — Source-Bounded Draft](06-PLATFORM-SYSTEMS/05-canonical-permission-catalogue.md)
- [29, 37.6–37.7. Authorization and Access-Control Specification](06-PLATFORM-SYSTEMS/06-authorization-access-control-specification.md)
- [19, 32, 37.5, 37.19–37.21. Launch Compliance and Privacy Evidence Register](06-PLATFORM-SYSTEMS/07-launch-compliance-and-privacy-evidence-register.md)
- [34–35. Roadmap, Success Checklist and Risks](06-PLATFORM-SYSTEMS/04-roadmap-risks-and-success-checklist.md)

## 07 — Page Catalog
- [36. Page Catalog — Master Index](08-PAGE-CATALOG/README.md)
- [00. Shared Pages](08-PAGE-CATALOG/00-shared-pages.md)
- [01. Social](08-PAGE-CATALOG/01-social.md)
- [02. Quiz](08-PAGE-CATALOG/02-quiz.md)
- [03. Forum](08-PAGE-CATALOG/03-forum.md)
- [04. Blog](08-PAGE-CATALOG/04-blog.md)
- [05. Shop](08-PAGE-CATALOG/05-shop.md)
- [06. Jobs](08-PAGE-CATALOG/06-jobs.md)
- [07. Stock Media](08-PAGE-CATALOG/08-stock-media.md)
- [08. Tools](08-PAGE-CATALOG/09-tools.md)
- [09. Ads](08-PAGE-CATALOG/10-ads.md)
- [10. Affiliate](08-PAGE-CATALOG/11-affiliate.md)
- [11. Platform Admin](08-PAGE-CATALOG/12-platform-admin.md)
- [12. Page-to-API, Permission & UI-State Traceability Register](08-PAGE-CATALOG/13-page-api-permission-ui-state-register.md)
- [13. Page-to-API Capability Map](08-PAGE-CATALOG/14-page-api-capability-map.md)

## 08 — Implementation
- [37. Implementation Specification & Acceptance Gates](07-IMPLEMENTATION/01-implementation-specification-acceptance-gates.md)
- [36–37.12. UI State and Acceptance-Test Specification](07-IMPLEMENTATION/02-ui-state-and-acceptance-test-specification.md)
- [17, 20–22, 37.12–37.15. Production Operations, DR and Capacity](07-IMPLEMENTATION/03-production-operations-dr-and-capacity-specification.md)
- [37.2. Schema Migration Readiness Register](05-DATA-ENGINEERING/04-schema-migration-readiness.md)
- [37.3. API, Event and Webhook Contract Readiness Register](05-DATA-ENGINEERING/05-api-event-webhook-contract-register.md)

## Document control
- Authoritative source: [Living Google Docs document](https://docs.google.com/document/d/1ZwWcMNTSsKBsaYClDsspJM9d9GQLNaWj7BirE1ADqxM/edit)
- Checked-in reference snapshot: Documentation v4.0.docx (internal title/version: PROJECT_CONTEXT.md 4.2)
- Internal source version: 4.2
- Source last-updated date stated in the document: 09 Dec 2026
- Translation status: Main sections 1–35 and 37 have been organized in English. The 12 linked page-catalog files contain 483 page rows; the row-level audit must be consulted for the exact coverage status. This does not imply independent implementation, legal, or security validation.
- Reference snapshot: [Original DOCX](../Documentation%20v4.0.docx)
