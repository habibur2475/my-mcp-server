# Project Knowledge — Master Index

> Central navigation for all project documentation.

## Getting Started

| Document | Purpose |
|---|---|
| [START_HERE.md](./START_HERE.md) | Documentation entry point, usage rules, and contributor guidance |
| [PROJECT_STATUS.md](./PROJECT_STATUS.md) | Current project status, milestones, risks, and next actions |

## Documentation Structure

The following is the intended organization for the knowledge base. Add each document when its content is ready; do not treat a listed or planned path as an existing specification.

| Area | Suggested path | Scope |
|---|---|---|
| Product | `01-PRODUCT/` | Product overview, vision, scope, requirements, user roles, user journeys, and business model |
| Architecture | `02-ARCHITECTURE/` | System architecture, technology decisions, service boundaries, integrations, and scalability |
| Design | `03-DESIGN/` | Design principles, design system, components, page specifications, and interaction flows |
| Engineering | `04-ENGINEERING/` | Repository conventions, application structure, coding standards, development workflow, and testing |
| Data | `05-DATA/` | Data model, database design, migrations, data ownership, retention, and lifecycle |
| Security | `06-SECURITY/` | Authentication, authorization, threat model, privacy, secure development, and incident response |
| Modules | `07-MODULES/` | Functional specifications for each product module |
| APIs & Events | `08-INTERFACES/` | API contracts, events, message schemas, versioning, and integration rules |
| Operations | `09-OPERATIONS/` | Environments, deployment, infrastructure, observability, backup, recovery, and runbooks |
| Quality | `10-QUALITY/` | Test strategy, acceptance criteria, performance, accessibility, and release gates |
| Decisions | `11-DECISIONS/` | Architecture Decision Records (ADRs) and approved product/technical decisions |
| Delivery | `12-DELIVERY/` | Roadmap, milestones, release notes, and implementation tracking |
| AI Guidance | `13-AI-GUIDANCE/` | Agent instructions, context-loading rules, task workflow, and verification requirements |

## Module Documentation

Module specifications should describe purpose, scope, actors, permissions, user flows, business rules, data ownership, API/event contracts, failure cases, security requirements, and acceptance criteria.

Potential module areas include:

- Identity, profiles, roles, permissions, and organization management
- Social feed, connections, messaging, and notifications
- Learning, assessments, quizzes, and community/forum features
- Jobs, careers, freelancing, and creator tools
- Marketplace, commerce, orders, vendors, and payments
- Wallet, payouts, revenue sharing, and financial ledger
- Search, recommendations, reporting, and administration

This list describes the current product direction, not a statement that these modules are implemented.

## Index Maintenance

- Link every completed documentation file from the appropriate section.
- Keep links relative to this directory.
- Remove or correct links when files move or are renamed.
- Mark planned documents as planned until they exist.
- Keep [PROJECT_STATUS.md](./PROJECT_STATUS.md) aligned with actual progress.
