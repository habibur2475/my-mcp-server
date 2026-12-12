# Cross-Module Capabilities and Creator Participation

**Document status:** Draft — architecture guidance  
**Approval status:** Not approved  
**Owner:** To be assigned  
**Related documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md), [Module Boundaries](08-module-boundaries.md), [Roles and Permissions](../03-PLATFORM-CORE/02-roles-and-permissions.md), [Notification System](../03-PLATFORM-CORE/04-notification-system.md), [Messaging System](../03-PLATFORM-CORE/09-messaging-system.md), [Search and Discovery](../03-PLATFORM-CORE/05-search-and-discovery.md), [Workflow and Automation](../03-PLATFORM-CORE/07-workflow-and-automation.md), [Revenue and Commission](../06-FINANCE-AND-ECONOMY/04-revenue-and-commission.md)

---

## 1. Purpose

Define how capabilities that span multiple business modules are represented without creating unnecessary standalone business modules.

Creator and contributor participation is a cross-module capability, not a separate business domain by default. People create content, learning materials, quizzes, services, products, and digital assets inside the modules that own those activities.

## 2. Core Architectural Decision

- A **business module** owns a distinct product domain, its business rules, data, workflows, and interfaces.
- A **user role or participation category** describes a person's current relationship to the platform or an organization. It does not automatically require a dedicated module.
- A **capability** is an action or set of actions a person is permitted to perform, subject to authorization, ownership, verification, entitlements, and applicable policy.
- A **cross-module capability** is a reusable concern that interacts with multiple business modules while preserving each module's ownership.

Therefore, do not create a standalone Creator Economy business module solely because users create or monetize content.

## 3. Creator and Contributor Participation

A person may act as a creator or contributor in one or more contexts, including:

- Publishing posts, pages, or community content in Social.
- Creating quizzes or assessments in Quiz.
- Publishing courses or lessons in Learning.
- Writing articles in Blog.
- Listing creative files and licensed assets in Stock Media.
- Offering products through E-commerce.
- Providing services or completing projects through Freelance Marketplace.

The module in which an item is created remains the authoritative owner of that item, its lifecycle, permissions, and domain-specific rules.

Creator or contributor status must not grant automatic access to every module or monetization feature. Access must be evaluated for the specific resource and action.

## 4. Capability Ownership

| Capability | Primary owner |
|---|---|
| Content creation, editing, publishing, and removal | The business module that owns the content type |
| Shared notifications, recipient inbox records, notification preferences, and channel delivery | Notification System (independent Shared Platform Core capability); the originating module owns event validity, recipient eligibility, resource state, and business context |
| Shared conversations, message history, delivery/read state, and context isolation | Messaging System (independent Shared Platform Core capability); the originating module owns the business context, participant eligibility, and context lifecycle |
| Cross-module search, query orchestration, projections, and discovery contracts | Search and Discovery (independent Shared Platform Core capability); source modules own source records, visibility, authorization, and lifecycle |
| Upload sessions, binary storage references, validation, processing, derivatives, and media delivery | Media and Storage (independent Shared Platform Core capability); source modules own business resources, attachment purpose, visibility, and lifecycle |
| Workflow definitions, workflow instances, approval orchestration, reusable triggers, and registered action execution | Workflow and Automation (independent Shared Platform Core capability); originating modules own business rules, authoritative records, and final domain actions |
| Shared configuration, feature rollout, audit capture, localization, and common reference-data contracts | Shared Platform Services (independent reusable Platform Core capability); security governance and source-domain ownership remain with their respective owners |
| Creator/contributor identity and public profile presentation | Shared identity/profile capabilities, with module-owned profile extensions where needed |
| Audience, followers, subscribers, and engagement | The module that owns the relevant relationship or interaction |
| Monetization eligibility and policy decisions | Shared policy/workflow capabilities with the relevant business and compliance owners |
| Offer, membership, subscription, or paid-content rules | The module that owns the offer or content, integrated with Finance |
| Payment collection, ledger, refunds, revenue allocation, and payouts | Finance and Economy |
| Cross-module creator performance views | Analytics/reporting projections; source events remain owned by their originating modules |
| Moderation, fraud review, appeals, and audit | Security and Admin, working with the owning module |

This ownership table is a high-level boundary. Detailed contracts must be defined in the relevant specifications.

## 5. Monetization and Revenue Integrity

Monetization is not a universal creator entitlement. Each monetized activity must have an explicitly supported business model and eligibility policy.

Examples may include:

- Eligible advertising revenue associated with supported content placements.
- Paid courses, lessons, or learning services.
- Paid digital assets and licensing.
- E-commerce product sales.
- Freelance service and project payments.
- Paid memberships, subscriptions, tips, or other approved offers where the owning module supports them.

Requirements:

- The owning module defines the product or service, its availability, and its domain rules.
- Finance and Economy owns payment records, the double-entry ledger, refunds, revenue allocation, fees, and payouts.
- Revenue must be attributable to a verified eligible transaction or other explicitly approved revenue source.
- Views, likes, followers, quiz participation, or other engagement metrics must not automatically create payable earnings unless a documented and validated program explicitly defines that rule.
- Creator dashboards may display financial projections or reported earnings, but must never become the financial source of truth.
- Eligibility, fees, revenue shares, payout conditions, reversals, and disputes must be transparent, configurable where appropriate, and documented.
- No guaranteed-income claim may be made.

## 6. Integration Rules

- Modules expose supported APIs, application services, or domain events for the data and actions they own.
- Any module that enables notifications must use the shared Notification System through registered source, event, category, and context contracts; it must not create a separate notification inbox or write to Notification private tables.
- Any module that enables private conversations must use the shared Messaging System through a registered context contract; it must not implement a separate messaging store or reuse a conversation from another module/resource context.
- Any module that needs configurable approvals, orchestration, or event-driven automation must integrate through Workflow and Automation using registered, versioned triggers, conditions, tasks, and action handlers; it must not create a parallel generic workflow engine or bypass its own domain authorization.
- Any module that needs shared platform configuration, feature rollout, audit capture, locale formatting, or common reference data must consume the relevant Shared Platform Services contract; it must not duplicate a global service or centralize domain-owned business rules and records.
- Any module that exposes searchable resources must integrate through the shared Search and Discovery provider contract; it must not write to Search private storage or assume an indexed document grants access. The source module remains authoritative for visibility, authorization, and resource lifecycle.
- Search results, suggestions, facets, counts, and discovery surfaces must apply current source-module authorization and preserve module/resource context.
- Notification System owns notification records, inbox state, preferences, and delivery orchestration. The originating module owns event validity, recipient eligibility, and business state.
- Messaging System owns conversation and message state. The originating module owns the context, participant eligibility, and context lifecycle.
- Cross-module dashboards consume authorized APIs or derived analytics projections; they do not query another module's private tables.
- Finance consumes validated transaction intents or events and applies its own authorization, idempotency, accounting, and reconciliation controls.
- Monetization policy changes must not silently bypass the owning module's content, marketplace, or moderation rules.
- Disabling a monetization capability must not delete the underlying content, creator profile, or historical financial records.
- Access to subscriber, supporter, buyer, or audience information must follow privacy settings and least-privilege authorization.

## 7. Non-Goals

This document does not define:

- A standalone Creator Economy business module.
- Final creator eligibility, age, verification, or country rules.
- Final pricing, commissions, royalty rates, or payout thresholds.
- A universal subscription or tipping product for every module.
- Detailed creator analytics metrics or attribution windows.
- Legal, tax, payment-provider, or regulatory conclusions.

Those decisions require dedicated product, finance, security, and launch-market specifications.

## 8. Required Follow-Up Specifications

The relevant specifications must define, where applicable:

- Module-specific creator and contributor journeys.
- Resource ownership, publication, licensing, and removal rules.
- Permission and entitlement matrices.
- Monetization eligibility, offer lifecycle, and policy enforcement.
- Payment, ledger, refund, revenue allocation, and payout contracts.
- Cross-module API/event contracts and data minimization.
- Analytics definitions, privacy, moderation, fraud controls, appeals, and auditability.
- Tests and measurable acceptance criteria.

---

**Architecture rule:** Treat creator and contributor participation as a cross-module capability. Keep each creation workflow in its owning business module and all authoritative financial operations in Finance and Economy.
