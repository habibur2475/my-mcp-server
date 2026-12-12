# Module Boundaries and Domain Ownership Specification

**Document ID:** ARC-08  
**Version:** 1.0  
**Status:** Draft  
**Approval Status:** Not Approved  
**Implementation Status:** Not Started  
**Owner:** Platform Architecture / Engineering  
**Last Updated:** 2026-12-12

**Related Documents:** Project Overview · System Architecture · Platform Core Architecture · Cross-Module Capabilities and Creator Participation · Roles and Permissions · Organization and Tenancy · Learning Module · Freelance Marketplace · Database Architecture · API Standards and Contracts · Security Architecture

---

## 1. Purpose

This specification defines the ownership boundaries between the Application Shell, Platform Kernel, shared platform capabilities, business modules, and Finance and Economy.

Its purpose is to prevent duplicated business logic, conflicting sources of truth, direct access to private module data, and uncontrolled dependencies as the Unified Digital Ecosystem grows.

The specification establishes:

- Which architectural area owns each capability.
- Which component owns authoritative business records and lifecycle rules.
- How modules consume shared capabilities.
- How modules communicate without accessing one another's private implementation.
- How cross-module workflows preserve the authority of each participating domain.
- How module registration, permissions, data access, and lifecycle remain controlled.
- How the initial modular monolith can evolve without prematurely requiring microservices.

This document defines logical boundaries and ownership rules. It does not finalize database schemas, endpoint definitions, event payloads, deployment topology, or every module's complete business requirements.

## 2. Architectural Position

The platform is one integrated application composed of independently governed domains and shared capabilities.

The logical architecture has five areas:

1. **Application Shell:** The unified user experience and module composition surface.
2. **Platform Kernel:** The minimum stable foundation required to register, compose, and operate platform components.
3. **Shared Platform Core:** Reusable capabilities that serve multiple modules through explicit contracts.
4. **Business Modules:** Product domains that own their business rules, resources, workflows, and domain data.
5. **Finance and Economy:** The authoritative financial domain for ledger, wallet, payments, revenue allocation, refunds, reconciliation, and payouts.

These are logical ownership boundaries. They do not require separate repositories, databases, deployments, or microservices in the initial release.

### 2.1 Logical Ownership Model

```mermaid
flowchart TB
    USER[Users and Organizations]
    SHELL[Application Shell]
    KERNEL[Platform Kernel and Module Registry]

    subgraph SHARED[Shared Platform Core]
      ID[Identity and Authentication]
      AUTHZ[Authorization]
      ORG[Organization and Tenancy]
      MSG[Messaging]
      NOTIFY[Notifications]
      SEARCH[Search and Discovery]
      MEDIA[Media and Storage]
      WORKFLOW[Workflow and Automation]
      SHARED_SERVICES[Audit, Configuration and Other Shared Services]
    end

    subgraph DOMAINS[Business Domains]
      SOCIAL[Social]
      QUIZ[Quiz]
      LEARNING[Learning]
      FORUM[Forum]
      BLOG[Blog]
      JOBS[Jobs]
      FREELANCE[Freelance Marketplace]
      COMMERCE[E-commerce]
      STOCK[Stock Media]
      ADS[Advertising]
      TOOLS[Productivity Tools]
    end

    FINANCE[Finance and Economy]
    DATA[(Domain-owned persistent data)]
    PROVIDERS[External Providers and Infrastructure]

    USER --> SHELL
    SHELL --> KERNEL
    KERNEL --> SHARED
    KERNEL --> DOMAINS
    DOMAINS --> SHARED
    DOMAINS --> FINANCE
    SHARED --> DATA
    DOMAINS --> DATA
    FINANCE --> DATA
    SHARED --> PROVIDERS
    FINANCE --> PROVIDERS
```

The diagram represents responsibility and integration relationships. It does not mean that every module may access every shared capability or database object.

## 3. Core Boundary Principles

### 3.1 One Authoritative Owner

Every business capability and authoritative record must have one clearly identified owner.

Other components may hold references, read models, projections, or explicitly replicated data for performance and integration purposes. Such copies must not become competing sources of truth.

### 3.2 Ownership Follows Business Meaning

A component owns a capability when it defines the authoritative business rules, state transitions, and lifecycle for that capability.

A technical function does not automatically become a shared platform service merely because multiple modules use similar code.

### 3.3 Reuse Through Contracts

A shared capability must expose a documented and versioned interface.

Consumers must not access its private repositories, tables, internal classes, or implementation details.

### 3.4 Domain Independence

A business module must be able to evolve its internal model without requiring unrelated modules to change, provided that its published contracts remain compatible.

### 3.5 Explicit Cross-Module Integration

Cross-module workflows must identify:
- The initiating module.
- The authoritative owner of each resource.
- The contract or event used for integration.
- The identity and authorization context.
- The failure, retry, and compensation behaviour where applicable.

### 3.6 Backend Authority

The owning backend domain validates resource ownership, eligibility, visibility, state transitions, and permissions.

Frontend navigation, module visibility, client-supplied identifiers, and cached search results never grant authorization.

### 3.7 Modular Monolith First

Logical boundaries must be enforced in code, dependency rules, data access, and tests even while modules run in one deployment.

Separate services are introduced only when measured operational or scaling needs justify them.

### 3.8 No Premature Generalization

Do not build a generic framework or shared service for a capability that has only one genuine owner and no validated cross-module requirement.

## 4. Application Shell Ownership

The Application Shell owns the unified presentation and composition experience.

It is responsible for:

- Global application layout and responsive navigation.
- Module discovery and navigation presentation.
- Composition of shared page-level experiences.
- User-facing session and account context presentation.
- Consistent design system integration.
- Module entry points and route composition.
- Display of authorized module availability.
- Global error, loading, and accessibility conventions.

The Application Shell does not own:

- Business-module records or workflows.
- Permission definitions or authoritative authorization decisions.
- Module enablement policy or registration state.
- Financial balances or transactions.
- Private module data.
- The permanent hardcoded list of available business modules.

The Shell consumes validated module metadata and approved interfaces. Hiding a navigation item is a usability decision, not an access-control mechanism.

## 5. Platform Kernel Ownership

The Platform Kernel owns only the minimum stable mechanisms required to compose and operate the platform.

Its responsibilities may include:

- Application composition contracts.
- Module identity and registration interfaces.
- Module manifest validation entry points.
- Module compatibility and lifecycle orchestration.
- Trusted execution and request context contracts.
- Stable platform-level identifiers and integration envelopes.
- Dependency and capability registration mechanisms.

The Kernel must not own:

- Social, learning, commerce, employment, or other product workflows.
- Every shared capability implementation.
- Financial business rules.
- Arbitrary user-defined executable code.
- Module-specific schemas or private data.
- A hardcoded permanent catalogue of every business module.

Keep the Kernel small. Changes to it have a broad impact and therefore require compatibility review and architecture-level tests.

## 6. Shared Platform Core Ownership

Shared Platform Core capabilities provide reusable services to eligible modules. Each capability has one owner and a documented contract.

| Capability | Authoritative responsibilities | Explicit exclusions |
|---|---|---|
| Identity and Authentication | Platform identities, authentication lifecycle, sessions and identity verification state | Module-specific business participation and resource ownership |
| Authorization | Permission catalogue integration, role assignments, scope-aware policy evaluation and authorization audit interfaces | Owning module's business eligibility and domain state transitions |
| Organization and Tenancy | Organizations, tenants, memberships, organizational structure and trusted tenant context | Module-specific business resources and automatic privilege inheritance |
| Messaging | Shared conversations, messages, conversation context binding, delivery/read state and conversation lifecycle | Eligibility for a business conversation and the originating business context |
| Notification System | Notification records, inbox state, preferences, delivery orchestration and channel integration | Whether a source event is valid or a recipient is eligible |
| Search and Discovery | Search infrastructure, indexing orchestration, query composition and discovery contracts | Source record ownership, current access authorization and source lifecycle |
| Media and Storage | Upload lifecycle, storage references, validation, processing, derivatives and delivery mechanisms | Business meaning, attachment purpose, content ownership and visibility policy |
| Workflow and Automation | Reusable workflow definitions, workflow execution orchestration, registered triggers and action dispatch | Domain rules, authoritative business decisions and final domain state |
| Shared Platform Services | Reusable audit capture, validated configuration, feature rollout, localization and common reference-data contracts | Centralizing module-owned rules or unrestricted configuration execution |

A capability may be implemented as one library or several internally separated projects. The implementation structure must follow the relevant capability specification.

### 6.1 Source-Domain Validation

Shared services must not assume that their own records prove business authorization.

Examples:

- Search may return a candidate result, but the source module remains authoritative for current visibility and access.
- Media may store a file and produce a derivative, but the source module decides who may attach, view, or remove it.
- Notification may deliver an event-derived message, but the source module determines whether the event and recipient are valid.
- Messaging may host a conversation, but the originating module determines who may participate and when the context closes.
- Workflow may orchestrate an approval, but the owning module validates and executes the final business action.

## 7. Business Domain Ownership Matrix

The following is the current documented initial business-domain catalogue. It is not a permanent or exhaustive list. The Module Registry must support future approved modules without requiring a redesign of the Kernel.

| Business module | Owns | Does not own |
|---|---|---|
| Social | Social profiles/extensions, connections, followers where defined, feed, posts, reactions, comments, groups, social interactions and social moderation workflows | Global identity, shared messaging infrastructure, global notification inbox, financial ledger |
| Quiz | Question banks, quiz definitions, assessment attempts, scoring rules, assessment results and quiz lifecycle | Learning course structure or general-purpose credential policy |
| Learning | Courses, programs, lessons, enrolment, learning access, progress, completion and learning records | Question-bank ownership and assessment scoring engine |
| Forum | Discussion categories, topics, threads, answers, votes, accepted answers, reputation rules and forum moderation workflows | Global messaging or identity |
| Blog | Articles, authorship, editorial workflow, revisions, publication state and blog-specific content rules | General social feed or global identity |
| Jobs | Vacancies, employer job postings, applications, recruitment stages, candidate evaluation workflow and job-specific records | Freelance contracts, general messaging infrastructure or payment ledger |
| Freelance Marketplace | Service listings, project briefs, proposals, freelance contracts, milestones, deliverables, acceptance workflow and marketplace reputation | Employment recruitment records, shared messaging infrastructure or authoritative financial ledger |
| E-commerce | Product catalogue, seller stores, inventory, carts, orders, checkout workflow, fulfilment state, returns and commerce-specific rules | Payment ledger, wallet balances, payout execution or shared media storage |
| Stock Media | Creative assets, contributor submissions, asset metadata, licensing offers, asset review and download eligibility rules | Binary storage infrastructure or authoritative royalty ledger |
| Advertising | Campaigns, advertiser-facing campaign configuration, placements, targeting constraints, delivery rules and advertising measurement definitions | Platform-wide authorization, source content ownership or financial ledger |
| Productivity Tools | Approved tool-specific workflows, user inputs and outputs, tool configurations and tool-owned records | A generic replacement for platform services or unrelated module workflows |

The table establishes ownership at the domain level. Detailed module specifications must define exact entities, state machines, permissions, APIs, events, and data lifecycle.

### 7.1 Module Scope Changes

A capability must not be moved between modules merely to simplify a folder tree.

A proposed ownership change requires:
- Documented reason and affected use cases.
- Identification of current authoritative records.
- Data migration and historical-reference plan.
- Contract compatibility and consumer impact analysis.
- Authorization, audit, privacy, and financial impact review.
- An approved Architecture Decision Record where the change is material.

## 8. Finance and Economy Ownership

Finance and Economy is the authoritative financial domain shared by monetized modules.

It owns, subject to its detailed specifications:

- Double-entry ledger and financial postings.
- Wallet accounts and authoritative balances derived from ledger records.
- Payment and payment-provider transaction records.
- Revenue allocation and commission calculations.
- Refunds, reversals, adjustments, and settlement records.
- Payout requests, execution state, and reconciliation.
- Financial controls, financial audit evidence, and financial reporting source records.
- Financially relevant reward and incentive postings where approved.

Business modules own the commercial workflow that creates a financial intent.

Examples:
- E-commerce owns the order and return workflow.
- Freelance owns the contract, milestone, delivery, and acceptance workflow.
- Learning owns course offers and enrolment eligibility.
- Stock Media owns asset licensing offers and download eligibility.
- Advertising owns campaign delivery and billable activity definitions.

The owning module submits a validated financial intent or event through an approved Finance contract. Finance independently validates authorization, idempotency, accounting rules, and transaction state before posting.

No business module may directly modify wallet balances, create authoritative ledger postings, or bypass Finance's controls.

Finance does not decide whether a course was completed, a product was delivered, a freelance milestone was accepted, or an asset license was granted. Those business facts remain owned by the originating module.

## 9. Cross-Module Capabilities and Creator Participation

### 9.1 Creator Is a Cross-Module Capability

Creator, contributor, educator, writer, seller, freelancer, and similar participation labels describe what a person does in one or more contexts. They are not automatically standalone business modules.

A person may create:
- Social posts in Social.
- Quizzes in Quiz.
- Courses and lessons in Learning.
- Discussions in Forum.
- Articles in Blog.
- Services and project deliverables in Freelance Marketplace.
- Products in E-commerce.
- Creative assets in Stock Media.

The module that owns the resource retains its business rules, lifecycle, visibility, and authoritative records.

Creator profile presentation, eligibility summaries, and cross-module performance views may be assembled from authorized source-module contracts or analytics projections. They must not duplicate source records or create a competing creator-owned copy of each resource.

### 9.2 Monetization

Creator or contributor status does not automatically grant monetization access.

The owning module defines whether an offer or activity is supported and whether its business requirements are met. Shared policy and workflow capabilities may support review and approval. Finance owns the resulting financial records.

Views, likes, followers, quiz participation, or other engagement metrics do not automatically create payable earnings unless a documented, validated, and approved revenue program explicitly defines that rule.

### 9.3 Messaging, Notifications, Search, Media and Workflow

These capabilities are shared platform services, not separate copies inside each business module.

- Messaging owns shared conversation and message infrastructure; the originating module owns context and participant eligibility.
- Notification System owns inbox and delivery state; the originating module owns event validity and recipient eligibility.
- Search owns indexing and discovery infrastructure; the source module owns source records, visibility, and authorization.
- Media owns binary storage and processing; the source module owns business attachment meaning and access policy.
- Workflow owns reusable orchestration; the source module owns business decisions and final state transitions.

## 10. Module Dependency Rules

Dependencies must be explicit, one-directional where possible, and enforced by the workspace architecture.

### 10.1 Allowed Dependency Direction

- Application Shell may consume published Kernel, shared capability, and module presentation contracts.
- Business modules may consume approved Platform Core contracts.
- Business modules may consume another module's published public contract only when a documented use case requires it.
- Finance may expose approved financial contracts to business modules; business modules may submit intents but may not depend on Finance's private implementation.
- Shared Platform Core capabilities may depend on Kernel contracts and approved technical infrastructure.
- The Kernel must not depend on business modules.
- UI libraries must not depend on backend infrastructure.
- Domain layers must not depend on API, Web, or persistence implementation details.

### 10.2 Prohibited Dependencies

The following are prohibited:

1. Direct access to another module's private database tables or repositories.
2. Importing another module's internal domain or infrastructure classes.
3. Circular module dependencies.
4. A shared service importing business-module internals to implement module-specific rules.
5. The Application Shell implementing business logic to bypass a module contract.
6. Finance business rules being reimplemented in a business module.
7. A business module writing directly to shared Notification, Messaging, Search, or Media private storage.
8. Frontend code importing privileged backend or database implementation packages.
9. Runtime execution of arbitrary module code or database-provided scripts as a substitute for validated contracts.

### 10.3 Cross-Module Calls

Within the modular monolith, modules should communicate through in-process application interfaces or published contracts rather than unnecessary internal HTTP calls.

Asynchronous integration may use domain events or durable messages where required.

The choice between synchronous calls and asynchronous events must reflect consistency, user experience, failure handling, and workload requirements. Events must not be introduced merely to make the architecture appear distributed.

## 11. Module Contracts and Manifests

Each registered module must publish validated metadata and declared capabilities.

A module manifest may describe:
- Stable module identifier and version.
- Display metadata and navigation entry points.
- Compatibility requirements.
- Required and optional platform capabilities.
- Published API and event contract versions.
- Permission definitions and supported scopes.
- Module lifecycle and availability metadata.
- Dependencies on other published contracts.

Manifest validation is not authorization.

The platform must:
- Validate manifest structure and supported versions.
- Reject undeclared or incompatible dependencies.
- Prevent duplicate or conflicting identifiers.
- Verify declared permissions and capability requirements.
- Avoid executing arbitrary code, scripts, or expressions from manifest or database content.
- Apply controlled registration, enablement, disablement, upgrade, deprecation, and retirement.
- Preserve audit history for administrative changes.

A module being registered or visible does not mean that every user may access it.

## 12. Data Ownership and Persistence Boundaries

### 12.1 Authoritative Ownership

Each module owns its domain records and the rules governing their creation, modification, deletion, retention, and visibility.

Shared infrastructure may provide database connections, transaction utilities, migration execution support, cache adapters, and object-storage adapters. These technical libraries do not own business records.

### 12.2 Database Access

In the initial modular monolith, multiple modules may use the same PostgreSQL deployment.

Physical database sharing does not remove logical ownership boundaries.

Requirements:
- Every domain table and migration has an explicit owning module or platform capability.
- A module accesses its own private records through its own repositories and application interfaces.
- Other modules use published contracts, authorized read interfaces, or maintained projections.
- Cross-module joins against private tables are prohibited.
- Shared identifiers and references must not expose private implementation details.
- Read models and projections must identify their source and refresh/consistency behaviour.
- Schema changes must be reviewed for contract and consumer impact.

The final schema, schema-per-module decision, migration tooling, transaction strategy, and connection-pooling design belong in Database Architecture.

### 12.3 Cross-Domain Transactions

Do not assume that a business workflow spanning multiple domains can be implemented as one unrestricted database transaction forever.

For a single-database operation, transaction boundaries must still respect ownership and consistency requirements.

For multi-step or asynchronous workflows:
- Define the authoritative state owner.
- Use idempotent commands and event handling.
- Record durable workflow state where required.
- Define retry and failure behaviour.
- Use compensating actions only where the business process supports them.
- Reconcile financial outcomes through Finance.

Financial postings must follow Finance's own transactional and ledger integrity requirements.

### 12.4 Deletion, Retention and Historical References

A module's disablement or retirement must not automatically delete its business records or financial history.

Deletion, anonymization, archival, legal hold, and retention must follow the applicable privacy, security, legal, and data lifecycle requirements.

References from other modules must remain valid, be explicitly tombstoned, or be migrated under a documented process.

## 13. Authorization and Tenant Boundaries

The owning module is responsible for enforcing authorization on its protected business operations, using the shared Platform Core authorization capability.

Requirements:
- Deny by default for protected operations.
- Validate identity, permission, resource scope, ownership, and trusted context.
- Validate organization and tenant membership independently.
- Do not infer permission from a role label, creator status, subscription, or module visibility.
- Do not trust user-supplied tenant IDs, owner IDs, module IDs, or resource relationships.
- Recheck high-risk authorization at execution time.
- Apply authorization to API, search, media, messaging, export, worker, and realtime access paths.
- Preserve the source module's authority when shared services process its data.

A shared capability may enforce its own infrastructure and access controls, but it must consult the source module's approved policy contract where business eligibility or resource visibility is involved.

## 14. Module Lifecycle and Governance

A module may progress through controlled lifecycle states such as:

- Proposed.
- Registered.
- Enabled.
- Restricted.
- Disabled.
- Deprecated.
- Retired.

The exact state machine and transition permissions must be defined by the Module Registry specification.

Lifecycle changes must consider:
- Existing users and active workflows.
- Data retention and historical access.
- Financial obligations and unsettled transactions.
- Published API and event contracts.
- Dependencies and consumers.
- Search indexes, media references, notifications, and scheduled jobs.
- Rollback and recovery.

Disabling a module must prevent new prohibited operations while preserving required historical records, financial obligations, audit evidence, and user data according to policy.

## 15. Testing and Architecture Enforcement

Architecture boundaries must be verifiable through automated checks and code review.

Required test categories include:

### 15.1 Ownership Tests
- Verify each domain resource has one authoritative owner.
- Verify that another module cannot mutate private records through an undocumented path.
- Verify shared services do not become alternate owners of business resources.

### 15.2 Dependency Tests
- Detect circular dependencies.
- Enforce Nx project tags and dependency constraints.
- Prevent imports of private module implementation.
- Prevent Web projects from importing backend-only infrastructure.
- Prevent domain layers from importing infrastructure or presentation layers.

### 15.3 Contract Tests
- Validate module manifests and compatibility.
- Validate published API and event contracts.
- Verify consumers handle supported contract versions.
- Verify unknown or incompatible contracts fail safely.

### 15.4 Authorization and Isolation Tests
- Verify cross-module resource access is denied unless an approved contract authorizes it.
- Verify tenant and organization boundaries.
- Verify source-module visibility is respected in search, media, notifications, and messaging.
- Verify disabled modules cannot continue accepting prohibited operations.

### 15.5 Financial Boundary Tests
- Verify business modules cannot directly modify ledger or wallet records.
- Verify financial commands are idempotent.
- Verify Finance validates transaction intents.
- Verify refunds, reversals, and payouts preserve financial auditability.

Documentation and folder structure alone are not evidence that these controls are implemented. Acceptance requires code-level checks and test results.

## 16. Initial Implementation Guidance

Implement the boundaries within the simplest operationally sound modular monolith.

Recommended order:
1. Establish Kernel and validated Module Registry foundations.
2. Establish Identity, Authorization, and Organization contracts.
3. Establish shared database and observability infrastructure without transferring domain ownership.
4. Implement one end-to-end business module using the agreed boundary pattern.
5. Add shared capabilities only when a real module integration requires them.
6. Establish Finance contracts before enabling real monetary workflows.
7. Add further business modules incrementally.
8. Introduce workers, dedicated realtime runtime, or independently deployed services only when requirements and measurements justify them.

Do not create empty projects or generic abstractions solely to make all modules look identical. Each module should implement only the layers and capabilities it actually needs while preserving the required ownership and dependency rules.

## 17. Architecture Acceptance Criteria

This specification is ready for approval when:

1. Application Shell, Kernel, Shared Platform Core, Business Modules, and Finance have distinct responsibilities.
2. Every documented business capability has one authoritative owner.
3. Shared services have explicit inclusion and exclusion boundaries.
4. Creator and contributor participation is treated as cross-module capability, not a standalone business module by default.
5. Finance owns authoritative financial records and postings.
6. Business modules own their commercial workflows and business resources.
7. Cross-module communication uses published contracts or approved events.
8. Direct access to another module's private implementation and tables is prohibited.
9. Module manifests are validated and never treated as authorization grants.
10. Authorization and tenant isolation remain enforced by trusted backend controls.
11. Shared services preserve source-module visibility and eligibility decisions.
12. Database ownership and migration responsibilities are explicit.
13. Cross-domain failure, retry, and transaction behaviour is addressed.
14. Module lifecycle changes preserve required records and obligations.
15. Architecture boundaries can be enforced and tested in CI.
16. The initial deployment remains a modular monolith unless measured requirements justify separation.
17. No performance, security, or production-readiness claim is made solely from this specification.

---

**End of Specification**

**Approval:** Pending explicit review.  
**Implementation Status:** Not implemented or verified by this document.
