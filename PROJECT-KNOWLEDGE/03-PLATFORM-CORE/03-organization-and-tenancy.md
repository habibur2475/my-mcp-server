# Organization and Tenancy Specification

**Document Status:** Draft  
**Approval Status:** Not Approved  
**Version:** 1.0  
**Document Type:** Platform Core Specification  
**Owner:** To Be Assigned  
**Last Updated:** 2026-12-12

**File Path:** `PROJECT-KNOWLEDGE/03-PLATFORM-CORE/03-organization-and-tenancy.md`

**Related Documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md) · [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md) · [Authentication and Users](01-authentication-and-users.md) · [Roles and Permissions](02-roles-and-permissions.md) · [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md) · [Cross-Module Capabilities](../02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md)

---

## 1. Purpose and Scope

This specification defines how the platform represents organizations, tenants, memberships, organizational hierarchy, teams, invitations, and tenant isolation.

The platform serves individuals as well as organizations, businesses, educational institutions, employers, sellers, teams, and other groups. A person must be able to use one platform identity while participating in multiple organizations and organizational contexts without creating separate accounts.

The design must support configurable organizational structures and future organization types without hardcoding a fixed list of business roles or organization categories into the platform core.

This specification defines:

- The distinction between identity, organization, tenant, membership, and team.
- Tenant boundaries and organizational hierarchy.
- Membership lifecycle and invitations.
- Organization ownership and administration.
- Scoped authorization integration.
- Tenant context resolution and isolation requirements.
- Cross-organization collaboration boundaries.
- Data ownership, integration, audit, privacy, and testing requirements.

It does not define the final database schema, API endpoints, billing model, legal entity verification process, HRMS workflows, or infrastructure topology. Those belong to their respective specifications.

These are target requirements, not evidence of implementation, security verification, or production readiness.

## 2. Design Goals

The system must:

1. Support one global platform identity for each person.
2. Allow an identity to participate in multiple organizations and tenants.
3. Keep organization structure separate from authentication and authorization mechanics.
4. Establish explicit tenant isolation boundaries.
5. Support configurable organization and team hierarchies.
6. Avoid implicit permission inheritance through organizational relationships.
7. Integrate with the data-driven Roles and Permissions system.
8. Support invitations, membership changes, suspension, departure, and ownership transfer.
9. Preserve auditability and historical references when memberships or organizations change.
10. Allow modules to use organization context without accessing another module's private data.
11. Begin with a simple modular-monolith implementation and avoid premature distributed tenancy infrastructure.
12. Keep the core model extensible without allowing arbitrary configuration to bypass security.

## 3. Core Concepts and Terminology

These concepts must remain distinct throughout the platform.

| Concept | Meaning | Primary responsibility |
|---|---|---|
| Platform identity | A human or machine identity recognized by the platform | Authentication and Users |
| User profile | User-facing personal or professional information | Identity/Profile capability |
| Tenant | A security and data-isolation boundary | Organization and Tenancy |
| Organization | A business, institution, group, or other managed entity | Organization and Tenancy |
| Organizational unit | A subordinate structural unit, department, branch, or division | Organization and Tenancy |
| Team | A collaboration or work grouping within an organization | Organization and Tenancy |
| Membership | A time-bound relationship between an identity and a tenant or organization | Organization and Tenancy |
| Role | A named collection of permissions | Roles and Permissions |
| Role assignment | A scoped grant of a role to an identity | Roles and Permissions |
| Entitlement | Access to a commercial or policy-controlled feature or allowance | Relevant commercial capability |
| Resource | A record or object owned by a user, organization, tenant, or module | Owning module |

### 3.1 Identity Is Global

A human identity belongs to the platform, not to one organization or tenant.

An organization must not create a separate authentication identity for every employee, student, contractor, seller, or team member.

Organization membership is a relationship attached to an existing platform identity. Removing a membership must not delete or disable the person's global account.

Machine identities are distinct from human identities and must follow the identity and service-security requirements in the relevant specifications.

### 3.2 Organization Is Not a Role

An organization is an entity and organizational context, not an authorization role.

Names such as Owner, Administrator, Manager, HR Officer, Teacher, Recruiter, Seller, or Member are not universal platform roles merely because they are common organization labels.

Access is granted through registered permissions and scoped role assignments as defined in Roles and Permissions.

### 3.3 Tenant Is Not a Display Group

A tenant is a security boundary, not merely a label, subscription name, organization page, or UI workspace.

Tenant isolation must be enforced by trusted backend and data-access controls. A tenant identifier in a URL or client request does not prove that the requester belongs to that tenant.

### 3.4 Organization and Tenant Are Different

An organization describes who is working together and how the entity is structured.

A tenant defines which data and resources must be isolated from other tenant contexts.

The platform must not assume that organization names, organization IDs, or parent-child relationships are sufficient security boundaries.

## 4. Tenancy Model

### 4.1 Logical Model

The target logical structure is:

```text
Platform
├── Global Identities
├── Personal Context
└── Tenants
    ├── Tenant A
    │   ├── Organization A1
    │   │   ├── Organizational Units
    │   │   └── Teams
    │   └── Organization A2 (if configured)
    └── Tenant B
        └── Organization B1
            ├── Organizational Units
            └── Teams
```

This is a conceptual model, not a final database schema.

### 4.2 Tenant Boundary

A tenant represents the maximum default boundary within which tenant-owned data may be accessed.

A tenant may contain one or more organizations where the approved business model requires it. The initial product may choose a simpler one-organization-per-tenant operating pattern, but the logical model must not silently equate the two concepts.

An identity may be a member of more than one tenant. Each tenant membership is independently validated and scoped.

### 4.3 Personal Context

Individuals must be able to use supported personal platform features without joining an organization.

Personal resources remain associated with the owning identity or the applicable personal context. They must not be silently placed in an unrelated organization or tenant.

The exact implementation of personal workspaces, personal tenant records, and resource ownership is an open decision. The platform must preserve the distinction between personal ownership and organization ownership.

### 4.4 Tenant Types

The platform may need different tenant categories, such as personal, business, educational, community, or other managed contexts.

These categories are descriptive and policy metadata. They must not create hardcoded authorization behavior or grant permissions automatically.

The initial set of tenant types and their eligibility rules remain open.

### 4.5 Tenant Creation

Tenant creation must be a controlled operation.

The creation workflow must:

- Validate the actor's eligibility and authority.
- Establish the initial tenant owner or accountable administrator.
- Apply the approved tenant configuration and defaults.
- Establish the initial organization relationship where applicable.
- Create the required audit record.
- Prevent client-supplied identifiers from determining privileged ownership.
- Avoid granting unrestricted platform administration.

Registration of a normal user account must not automatically create an organization or grant organization ownership unless the user explicitly completes an authorized organization-creation workflow.

## 5. Organization Model

### 5.1 Organization Identity

Each organization must have a stable internal identifier independent of its display name, slug, domain, contact address, or external registration number.

Organization names and public identifiers may change under controlled rules. Internal references and historical audit records must remain stable.

### 5.2 Organization Attributes

The logical organization record may support attributes such as:

- Stable internal identifier.
- Display name and optional public handle.
- Organization category or type.
- Description and branding references.
- Contact and location information where provided.
- Parent organization reference where hierarchy is enabled.
- Tenant association.
- Lifecycle status.
- Verification status and evidence references where applicable.
- Creation and update metadata.

This is a logical capability list, not a final schema. Collect only information required for a defined purpose.

Sensitive verification evidence must be held and accessed under the relevant security and privacy controls.

### 5.3 Organization Types Are Extensible

Organization categories may include businesses, educational institutions, non-profit groups, communities, agencies, teams, and other supported entities.

The list must be extensible through validated configuration or registered type definitions where appropriate. A type label must not itself grant permissions or establish legal verification.

### 5.4 Organization Ownership

An organization must have at least one accountable owner or an explicitly approved equivalent governance arrangement while it is active.

Ownership is a business relationship and administrative responsibility. It is not an unrestricted platform superuser privilege.

Owner responsibilities may include organization settings, membership governance, ownership transfer, and approved administrative tasks. The actual allowed operations must be represented by scoped permissions and applicable workflows.

A tenant or organization must not become permanently inaccessible merely because one owner's account is deleted, suspended, or unavailable. Recovery and transfer procedures must be defined and audited.

### 5.5 Multiple Owners and Administrators

The model must support more than one authorized organization administrator and, where approved, multiple owners or co-owners.

Ownership and administrative authority must be distinguishable. An administrator must not automatically be able to transfer ownership, remove all owners, or perform every high-risk action.

High-risk changes may require independent approval and stronger authentication according to Security Architecture and Roles and Permissions.

## 6. Organizational Hierarchy

### 6.1 Hierarchy Support

An organization may contain subordinate units, such as:

- Divisions.
- Departments.
- Branches.
- Campuses.
- Faculties.
- Locations.
- Projects or other managed units.

These are examples, not a fixed or mandatory hierarchy.

The platform must support configurable structural labels and parent-child relationships without hardcoding a universal corporate chart.

### 6.2 Hierarchy Integrity

Where hierarchy is enabled:

- Each child unit must have a valid parent within the permitted organization and tenant boundary.
- Cycles must be prevented.
- A unit must not be attached to an unrelated tenant.
- Re-parenting must be authorized and audited.
- Deleting or deactivating a parent must not silently orphan or erase child records.
- Structural changes must preserve historical references where required.

The initial hierarchy depth limit and allowed structure types remain open. Do not impose arbitrary unlimited recursion without considering validation, query cost, and administrative usability.

### 6.3 No Automatic Permission Inheritance

Parent-child structure does not automatically grant access.

A member of a parent organization or department must not automatically gain access to every child organization, branch, department, team, or resource.

A permission may support explicitly defined descendant or ancestor scope only when the permission definition and authorization policy allow it. Such scope must be evaluated server-side and must not be inferred from the existence of a hierarchy relationship.

### 6.4 Organizational Unit Versus Separate Organization

Use an organizational unit when the entity is a structural part of one organization and does not require independent governance, membership, tenant isolation, or commercial ownership.

Use a separate organization when it needs its own identity, governance, membership, or independently managed business relationship.

The platform must not create a new tenant or organization for every department or team by default.

## 7. Teams

### 7.1 Team Purpose

Teams support collaboration and assignment of work within an organization.

A team may represent a project group, operational unit, department team, class group, working group, or another approved collaboration context.

Teams are not independent tenants by default.

### 7.2 Team Membership

A person may belong to multiple teams within the same organization, subject to membership and policy rules.

Team membership is separate from organization membership and does not automatically create a new platform identity or tenant membership.

Team-level permissions must use explicit team scope and the Roles and Permissions evaluator.

### 7.3 Team Lifecycle

Teams may be created, renamed, reorganized, archived, or dissolved by authorized actors.

Archiving a team must not silently delete its messages, files, tasks, audit records, or other module-owned resources.

Team creation and management must respect the owning organization's lifecycle and tenant boundary.

### 7.4 Team Hierarchy

Nested teams or team hierarchies are not required in the initial model.

They may be introduced only when a verified product requirement exists and their scope, permission, and lifecycle behavior can be defined without creating ambiguous inherited access.

## 8. Membership Model

### 8.1 Membership Relationship

Membership links a platform identity to a tenant and, where applicable, one or more organizations or organizational units.

A membership must identify:

- The target identity.
- The tenant and relevant organization context.
- Membership category or relationship type where needed.
- Lifecycle status.
- Start and end/expiry information where applicable.
- Invitation or admission source where relevant.
- The actor or workflow responsible for the change.
- Approval and audit references where required.

These are logical requirements, not final database column names.

### 8.2 Multiple Memberships

A person may:

- Belong to multiple organizations.
- Hold different responsibilities in each organization.
- Belong to multiple teams within an organization.
- Be an external collaborator in one organization and an employee or administrator in another.
- Have no organization membership and use personal platform features.

Permissions from one organization or tenant must never leak into another.

### 8.3 Membership Is Not Employment

Organization membership does not establish employment, contractor status, student enrollment, legal agency, or another regulated relationship.

Employment and recruitment records belong to the Jobs module or other relevant business domain. Learning enrolment belongs to Learning. Seller and buyer relationships belong to E-commerce. These modules may reference organization identity through documented interfaces, but retain ownership of their domain records.

### 8.4 Membership Categories

A membership may describe a relationship such as employee, student, contractor, volunteer, partner, external collaborator, or general member.

These labels are descriptive unless a specific owning workflow defines a verified business rule. They must not automatically grant roles, permissions, trust, employment status, or financial eligibility.

### 8.5 Membership Lifecycle

The system should support a controlled lifecycle, including:

- Invited.
- Pending Acceptance.
- Active.
- Suspended.
- Expired.
- Left.
- Removed.
- Revoked.

The exact state names and transitions must be standardized during implementation design.

Membership lifecycle requirements:

- Only authorized actors or workflows may create or change membership.
- A pending invitation must not grant active organization access.
- Suspended, expired, removed, or revoked membership must not authorize protected operations.
- A user must be able to leave an organization where policy permits.
- Removal must revoke the relevant organization-scoped grants and sessions/context as required.
- Membership changes must invalidate affected authorization decisions.
- Historical membership and audit references must be retained according to the approved data lifecycle policy.

### 8.6 Suspension and Removal

Suspending a membership restricts participation in the relevant organization context; it does not automatically suspend the person's global platform account.

Removing a member must not delete the global identity or erase module-owned historical records.

The owning module must decide how the member's existing content, assignments, transactions, and authored records are handled. Ownership must not be silently transferred merely because a membership ends.

## 9. Invitations and Join Requests

### 9.1 Invitation Workflow

Organizations may invite existing platform users or people who have not yet registered.

The invitation workflow must:

1. Be initiated by an authorized actor.
2. Validate the actor's permission and organization scope.
3. Identify the intended invitee using an approved contact or identity method.
4. Create a pending invitation with a secure, time-limited acceptance mechanism.
5. Avoid granting active membership before acceptance and required checks.
6. Prevent unauthorized reuse, replay, or modification of the invitation.
7. Record invitation creation, delivery status where available, acceptance, expiry, cancellation, and rejection.
8. Create or activate membership only after required validation.
9. Trigger authorization updates and relevant notifications.

Invitation tokens must be unpredictable, protected, single-use where appropriate, and stored safely. Do not expose them in logs or analytics.

### 9.2 Invitation Acceptance

Acceptance must verify that the accepting identity is the intended invitee or otherwise satisfies the approved identity-binding policy.

A user must not be able to accept an invitation for another person merely by knowing an organization ID or invitation URL.

An invitation must not bypass account verification, age, legal, security, or organization policy requirements where those apply.

### 9.3 Join Requests

An organization may allow eligible users to request membership.

Join requests must be reviewed by authorized organization actors or processed through an explicitly approved automatic admission policy.

Public discoverability or the ability to submit a join request does not grant membership.

### 9.4 Invitation Administration

Authorized administrators may resend, cancel, expire, or review invitations within their permitted scope.

Repeated invitations and acceptance attempts must be rate-limited and audited. Responses must avoid exposing whether an unrelated person's private account exists.

## 10. Roles and Permissions Integration

### 10.1 Separate Ownership

Organization and Tenancy owns organization, tenant, team, and membership facts.

Roles and Permissions owns permission definitions, role definitions, role assignments, authorization evaluation, and privileged-access controls.

Organization and Tenancy must not implement a parallel role engine or maintain an independent source of effective permissions.

### 10.2 Scope Mapping

The authorization system may evaluate supported scopes such as:

- Platform.
- Tenant.
- Organization.
- Organizational unit.
- Team.
- Self.
- Specific resource.

A scope is valid only when the permission definition supports it and trusted server-side context confirms the relationship.

The final scope identifiers and resource mapping must be aligned with the Roles and Permissions and Database Architecture specifications.

### 10.3 Explicit Assignment

A membership does not automatically grant every organization permission.

A role assignment must explicitly identify its identity, role, scope, lifecycle, and applicable constraints.

The organization owner or administrator receives only the permissions explicitly assigned through approved role and assignment workflows.

### 10.4 No Cross-Tenant Privilege Inheritance

A role assignment in Tenant A must not grant access to Tenant B.

A global platform permission, if any, must be separately defined, narrowly assigned, and audited. It must not be inferred from organization ownership or membership in multiple tenants.

### 10.5 Membership Revocation

When membership is suspended, removed, expired, or revoked:

- Relevant scoped role assignments must become ineffective according to the authorization lifecycle rules.
- Existing sessions and active connections must be revalidated where required.
- Cached decisions must be invalidated.
- Pending background work must recheck current membership and authorization before executing.
- Tenant context must not remain usable solely because it was previously selected.

## 11. Tenant Context Resolution

### 11.1 Trusted Context

Every tenant-scoped operation must resolve its tenant context from trusted server-side information and validate it against:

- The authenticated identity or service identity.
- Current tenant and membership status.
- The requested resource's authoritative tenant ownership.
- The requested permission and scope.
- Relevant account, module, and policy lifecycle state.

A tenant identifier supplied by the client may select a requested context, but it is never proof of authorization.

### 11.2 Context Switching

A user who belongs to multiple tenants may select an active tenant context through an explicit context-switching workflow.

Context switching must:

- Verify current membership and account state.
- Establish a new trusted server-side request context.
- Re-evaluate authorization for subsequent operations.
- Avoid carrying privileged permissions from the previous tenant.
- Be auditable where required.
- Avoid exposing data from the previously selected tenant through stale client state or caches.

A context switch is not a role change and does not itself grant additional permissions.

### 11.3 Missing or Ambiguous Context

If an operation requires a tenant but no valid tenant context can be established, it must fail closed.

The system must not guess a tenant based on a display name, most recent browser selection, user-supplied resource ID, or arbitrary default.

Public and genuinely personal operations may use separately defined access paths that do not require an organization tenant.

### 11.4 Service and Background Context

Background jobs, scheduled tasks, webhooks, and internal service calls must carry an explicit attributable service or actor identity and the minimum tenant context required.

They must not execute as an unrestricted organization owner or platform administrator.

Before performing delayed work, the system must revalidate relevant tenant, membership, resource, and authorization state. A queued message is not permanent authorization.

## 12. Tenant Isolation Requirements

Tenant isolation is mandatory across every relevant access path.

### 12.1 Data Access

- Every tenant-owned resource must have an authoritative tenant association or an equivalent enforceable ownership path.
- Queries must constrain access to the validated tenant context.
- Resource identifiers must never be treated as proof of tenant ownership.
- Reads, writes, updates, deletes, and relationship traversals must enforce tenant boundaries.
- Bulk operations must validate every affected resource.
- Cross-tenant joins or aggregation must occur only through explicitly authorized, privacy-reviewed operations.
- Database constraints and access controls should reinforce application-level checks where supported.

### 12.2 APIs and Application Services

Every tenant-scoped API or application operation must validate caller identity, tenant context, resource ownership, and permission.

The API must not trust a client-supplied tenant ID, organization ID, role, membership status, or owner flag.

Internal application services must preserve the caller's authorization context or use a narrowly scoped service identity with explicit authority.

### 12.3 Search and Discovery

Search indexes, autocomplete, recommendations, filters, and discovery services must respect resource visibility and tenant boundaries.

A search result must not reveal the existence, title, metadata, snippet, count, or other private information of a resource from an unauthorized tenant.

Search indexing is a derived representation and must not become an alternate authorization source.

### 12.4 Files and Media

File uploads, previews, downloads, thumbnails, exports, and generated media must preserve tenant ownership and access policy.

Storage object keys must not be treated as secret authorization tokens.

Signed URLs or equivalent temporary access mechanisms must have narrow scope and validity. Sensitive access must be revalidated where the delivery architecture supports it.

### 12.5 Cache and Session State

Cache keys and cached records must include the relevant tenant and authorization context.

A response cached for one tenant must never be returned to another tenant.

Tenant context must be considered when caching:

- API responses.
- Permission decisions.
- Search results.
- Organization configuration.
- Dashboard and reporting data.
- File metadata.
- Background-job state.

Client-side cached data must be cleared or isolated when switching tenants or when access is revoked.

### 12.6 Events, Queues, and Webhooks

Tenant context and resource ownership must be explicit in relevant internal events and background-job payloads.

Consumers must validate the event's source, schema, tenant context, and current authorization/lifecycle requirements before applying a protected action.

Do not treat possession of an event payload as proof that the requested action remains authorized.

Webhook endpoints must authenticate and validate the external sender and must not allow a caller to forge another tenant's context.

### 12.7 Reports, Analytics, and Exports

Tenant-specific reports and exports must enforce the same access rules as source records.

Cross-tenant analytics must be a separately authorized capability with documented aggregation, privacy, and data-minimization rules.

Aggregated output must not accidentally expose identifiable private records or enable unauthorized inference.

### 12.8 Administrative and Support Access

Support or platform operators must not receive automatic access to all tenant data.

Any exceptional access must be explicitly authorized, limited to the necessary purpose and duration, attributable, auditable, and subject to review.

Tenant administrators must not gain platform-wide administrative authority.

## 13. Cross-Organization Collaboration

Some platform capabilities may allow users or organizations to collaborate across organizational boundaries.

Examples may include:

- Inviting an external consultant.
- Sharing a specific document or project.
- Working with an external client or supplier.
- Publishing a public resource.
- Participating in a shared community.

Such collaboration must use explicit resource-level sharing or a documented cross-tenant integration.

It must not weaken tenant isolation or create implicit membership in the other organization.

A shared resource must define:

- Its owning tenant and module.
- The authorized recipient identity or organization.
- The permitted actions.
- The sharing duration or revocation conditions where applicable.
- Whether onward sharing is allowed.
- The audit and privacy requirements.

Access to one shared resource must not grant access to the owner's entire tenant, organization, or related records.

Cross-tenant financial, identity, and administrative operations require their own explicit business and security controls.

## 14. Organization and Tenant Lifecycle

### 14.1 Organization Lifecycle

The organization lifecycle should support controlled states such as:

- Draft or Pending Setup.
- Active.
- Restricted.
- Suspended.
- Closing.
- Archived.
- Dissolved or Retired.

Exact states and transitions remain subject to product and legal review.

### 14.2 Tenant Lifecycle

The tenant lifecycle should support controlled states such as:

- Provisioning.
- Active.
- Restricted.
- Suspended.
- Closing.
- Archived.
- Retired.

Tenant lifecycle is distinct from the status of any one organization or member.

### 14.3 Lifecycle Enforcement

A suspended or retired tenant must not continue to provide ordinary access to protected tenant resources.

Lifecycle changes must define their effects on:

- Authentication and context selection.
- Membership and role assignments.
- API and application operations.
- Active sessions and connections.
- Files, search, exports, and background jobs.
- Subscriptions, billing, and financial obligations.
- Data retention, export, and deletion.
- Audit and support access.

The owning specifications must define detailed consequences. Disabling access must not silently delete business or financial records.

### 14.4 Closure and Deletion

Closing an organization or tenant is a controlled lifecycle workflow, not a simple hard delete.

Before closure, the system must address:

- Outstanding ownership and administrator responsibilities.
- Active memberships and invitations.
- Pending work and contracts.
- Module-owned content and resources.
- Financial transactions, balances, refunds, and obligations.
- Legal or policy retention requirements.
- Data export and access requests.
- External integrations and credentials.
- Audit history and recovery requirements.

The platform must not promise immediate or complete deletion where another documented obligation requires retention. The final retention and deletion rules belong to Privacy and Data Lifecycle and Finance specifications and must be reviewed for the applicable jurisdictions.

### 14.5 Ownership Transfer and Recovery

Ownership transfer must be an explicit, authorized, auditable workflow.

It must verify the current authority, the receiving identity's eligibility and acceptance, and any required independent approval.

The platform must define a recovery route for abandoned organizations or unavailable owners. Recovery must not be based solely on an email request, display name, or first-registration status.

## 15. Verification and Trust

Organization verification is separate from account contact verification and membership.

Where verification is offered, the owning workflow must define:

- What is being verified.
- The evidence required.
- The authority or provider that reviews it.
- Verification status and timestamps.
- Expiry, renewal, and revocation rules.
- The features that may rely on the verification.
- Review, appeal, and audit processes.

A verified organization must not automatically receive higher platform permissions, unlimited reach, financial eligibility, or trust in unrelated modules.

Legal entity, employer, educational institution, seller, and payment verification may require different evidence and must remain owned by the relevant business or compliance workflows.

## 16. Data Ownership and Integration

### 16.1 Platform Core Ownership

Organization and Tenancy owns:

- Tenant identity and lifecycle metadata.
- Organization identity and lifecycle metadata.
- Organizational hierarchy.
- Team structure and team membership.
- Tenant and organization membership.
- Invitation and join-request lifecycle.
- Tenant context resolution contracts.
- Organization-level administrative metadata.

### 16.2 Other Domain Ownership

Organization and Tenancy does not own:

- Authentication credentials or global account lifecycle.
- Permission catalog, role definitions, and authorization evaluator.
- Employment contracts, job applications, or HR-specific records.
- Course enrolment and learning progress.
- Seller accounts, orders, or marketplace transactions.
- Financial ledger, wallet balances, payments, refunds, or payouts.
- Module-owned content, files, or business workflows.

Those records remain with their respective owning specifications and modules.

### 16.3 Integration Contracts

Modules should consume organization and tenant information through documented application services, APIs, or domain events.

Integration must expose only the fields required for the caller's authorized purpose.

Modules must not directly modify organization membership tables or another module's private data.

### 16.4 Events

The capability may publish events for lifecycle changes, such as:

- Tenant created, activated, restricted, suspended, or retired.
- Organization created, updated, reorganized, or archived.
- Membership invited, activated, suspended, expired, removed, or revoked.
- Team membership changed.
- Ownership transferred.
- Tenant context or security policy changed.

These are event concepts, not final event names or schemas.

Events must be versioned where necessary, attributable, idempotently processed, and protected against cross-tenant confusion.

Consumers must tolerate retries and duplicate delivery. Event publication must not create a false claim that every downstream consumer has completed its work.

## 17. Audit and Monitoring

Security- and governance-relevant actions must be auditable, including:

- Tenant creation and lifecycle changes.
- Organization creation and configuration changes.
- Hierarchy changes and re-parenting.
- Ownership and administrator changes.
- Membership invitations, acceptance, suspension, and removal.
- Team creation and membership changes.
- Context switching where required by risk policy.
- Verification decisions.
- Cross-tenant sharing and exceptional support access.
- Tenant isolation failures and denied cross-boundary access attempts.
- Closure, export, retention, and deletion actions.

Audit records should identify the actor, target, action, tenant and organization context, result, timestamp, reason/reference, and correlation context where appropriate.

Audit data must be protected against unauthorized alteration or deletion. Avoid logging invitation tokens, credentials, or unnecessary sensitive personal information.

Monitoring should detect unusual invitation activity, repeated cross-tenant access denials, abnormal membership changes, suspicious ownership transfers, and unexpected administrative access.

## 18. Security and Abuse Cases

The design and implementation must address at least:

- Forged or guessed tenant and organization identifiers.
- Broken object-level authorization across tenants.
- Membership spoofing or unauthorized activation.
- Invitation theft, replay, forwarding, and account misbinding.
- Unauthorized self-joining or privilege escalation.
- Cross-tenant cache leakage.
- Search, file, report, and export leakage.
- Background jobs executing with stale membership.
- Forged or misrouted events and webhooks.
- Parent-child hierarchy privilege escalation.
- Unauthorized ownership transfer.
- Abandoned organization takeover.
- Tenant suspension bypass.
- Team membership used to bypass organization policy.
- Unauthorized support or platform-operator access.
- Data leakage during organization closure or tenant migration.
- Race conditions between membership revocation and protected operations.

## 19. Failure Handling and Consistency

- Missing, invalid, or ambiguous tenant context must fail closed for tenant-scoped operations.
- Failure to validate current membership must not fall back to a cached allow decision for high-risk operations.
- A tenant or organization lifecycle transition must be processed safely and idempotently.
- Partial invitation delivery must not create active membership.
- Duplicate invitation acceptance must not create duplicate memberships or grants.
- Concurrent ownership or membership changes must preserve integrity.
- Delayed events and jobs must revalidate current state before sensitive actions.
- Cross-tenant operations must not be retried under a broader identity or scope as a fallback.
- Administrative failures must be visible and auditable without disclosing sensitive internal data.

The detailed transaction, isolation, retry, and outbox strategies belong in Database Architecture and API/Event specifications.

## 20. Privacy and Data Lifecycle

Organization membership and tenant context may reveal employment, education, business relationships, or other sensitive associations.

The platform must:

- Collect only information needed for a documented purpose.
- Apply visibility controls to organization directories and membership lists.
- Avoid exposing private membership through public search by default.
- Separate public organization profile fields from private administrative data.
- Restrict access to invitations, join requests, and verification evidence.
- Support applicable correction, export, retention, and deletion workflows.
- Preserve required financial and audit records according to their owning policies.
- Avoid using organization membership for unrelated profiling or disclosure without an approved purpose.

Detailed privacy, consent, retention, and deletion rules belong in Privacy and Data Lifecycle.

## 21. Performance and Scalability

The initial implementation should use the modular-monolith architecture and a straightforward, indexed tenant/membership lookup strategy.

Do not introduce a separate tenancy service, distributed tenant directory, database-per-tenant fleet, or complex sharding strategy without measured operational or isolation requirements.

The design must be compatible with future data partitioning and service extraction, but must not claim that a particular tenant count or concurrent-user target is already supported.

Performance validation should measure realistic patterns, including:

- Identity membership lookup across multiple tenants.
- Tenant-scoped list and detail queries.
- Organization hierarchy reads and changes.
- Permission evaluation using organization and tenant scope.
- Large organization membership administration.
- Context switching.
- Search, reports, exports, and background work under tenant isolation.

Capacity targets and acceptance thresholds must be established in Scalability and Capacity and validated through representative load tests.

## 22. Testing and Verification Requirements

### 22.1 Identity and Membership

- One identity can belong to multiple organizations and tenants.
- Different memberships have independent lifecycle states.
- Removing one membership does not delete the global identity.
- Membership labels do not automatically grant permissions.
- Suspended, expired, or revoked membership cannot access protected tenant resources.

### 22.2 Tenant Isolation

- A user in Tenant A cannot read or modify Tenant B resources without explicit authorization.
- Forged tenant IDs and resource IDs are rejected.
- Tenant context is resolved and validated server-side.
- API, search, cache, file, export, report, and background-job paths enforce isolation.
- Cross-tenant aggregation requires explicit authorization.
- Switching tenants does not expose stale data from the previous context.

### 22.3 Organization Hierarchy

- Invalid parent references and cycles are rejected.
- Parent membership does not automatically grant child access.
- Child membership does not automatically grant parent access.
- Re-parenting requires authorization and creates an audit record.
- Deactivating a parent does not silently delete child data.

### 22.4 Invitations and Ownership

- Only authorized actors can invite or approve members.
- Pending invitations grant no active access.
- Expired, cancelled, replayed, or misbound invitations are rejected.
- Ownership transfer validates both parties and required approvals.
- An unavailable owner does not cause automatic privilege escalation.

### 22.5 Authorization and Revocation

- Role assignments use the common Roles and Permissions evaluator.
- Organization membership alone does not grant unrelated permissions.
- Role grants from one tenant do not apply to another tenant.
- Membership changes invalidate affected authorization decisions.
- Delayed jobs and active connections revalidate relevant state.
- Privileged organization operations enforce approval and audit requirements.

### 22.6 Lifecycle and Privacy

- Suspended and retired tenants cannot continue ordinary protected access.
- Closure does not silently erase financial or required audit records.
- Public organization data and private membership information follow separate visibility rules.
- Cross-tenant support access is explicitly authorized and auditable.

Security acceptance requires automated test evidence, code review, and appropriate security testing. Documentation alone is not proof.

## 23. Acceptance Criteria

- [ ] Global platform identity is independent of tenant and organization membership.
- [ ] Tenant and organization are distinct concepts with documented ownership.
- [ ] Personal platform use does not require joining an organization.
- [ ] A user can belong to multiple tenants and organizations.
- [ ] Tenant context is resolved and validated server-side.
- [ ] Tenant isolation is enforced across all relevant access paths.
- [ ] Organization hierarchy is configurable and structurally validated.
- [ ] Parent-child relationships do not imply permission inheritance.
- [ ] Team membership is distinct from organization and tenant membership.
- [ ] Membership lifecycle and invitation workflows are defined.
- [ ] Membership changes invalidate affected role assignments and authorization decisions.
- [ ] Roles and Permissions remains the only authoritative authorization evaluator.
- [ ] Organization ownership does not imply unrestricted platform access.
- [ ] Ownership transfer and recovery are controlled and auditable.
- [ ] Cross-organization collaboration uses explicit resource sharing.
- [ ] Tenant and organization closure preserves applicable data and financial obligations.
- [ ] Search, files, caches, reports, exports, events, and background jobs enforce tenant isolation.
- [ ] Privacy and membership visibility rules are documented.
- [ ] Automated tests cover cross-tenant denial, hierarchy, invitations, lifecycle, and revocation.
- [ ] Performance and capacity claims are validated independently.

## 24. Open Decisions

The following details require review in the relevant product and technical specifications before implementation:

| ID | Decision | Status |
|---|---|---|
| TEN-01 | Whether the initial operating model is strictly one organization per tenant or permits multiple organizations per tenant | Open |
| TEN-02 | Whether personal contexts are represented as dedicated personal tenants or through a separate personal ownership scope | Open |
| TEN-03 | Initial tenant and organization categories and their creation eligibility | Open |
| TEN-04 | Whether organizational units and separate child organizations both launch initially | Open |
| TEN-05 | Allowed hierarchy depth, structural types, and re-parenting constraints | Open |
| TEN-06 | Whether teams support nested structures in a later phase | Open |
| TEN-07 | Exact membership states, transitions, and approval requirements | Open |
| TEN-08 | Invitation expiry, resend, acceptance, and identity-binding policy | Open |
| TEN-09 | Organization verification methods and responsible workflows | Open |
| TEN-10 | Ownership transfer, abandoned-organization recovery, and exceptional support access | Open |
| TEN-11 | Cross-tenant resource-sharing and collaboration policy | Open |
| TEN-12 | Tenant lifecycle behavior for subscriptions, billing, exports, and retention | Open |
| TEN-13 | Final database schema, indexes, constraints, and tenant query enforcement | Open |
| TEN-14 | Exact API contracts, event schemas, and revocation propagation objectives | Open |
| TEN-15 | Initial tenant scale, workload model, and measurable performance objectives | Open |

Do not silently resolve these decisions through implementation defaults. Record approved choices in the relevant specification or an Architecture Decision Record.

## 25. Implementation Guidance

The recommended initial approach is a centralized Organization and Tenancy capability inside the modular monolith.

It should provide:

1. Stable tenant and organization identities.
2. Explicit tenant-to-organization relationships.
3. Configurable organizational hierarchy with validated parent-child links.
4. Team and membership lifecycle management.
5. Secure invitation and join-request workflows.
6. Server-side tenant context resolution.
7. A consistent integration contract with Roles and Permissions.
8. Tenant-aware data-access and query boundaries.
9. Auditable ownership and lifecycle operations.
10. Automated isolation, revocation, and lifecycle tests.

Keep organization facts and membership ownership in this capability. Keep role definitions, permission evaluation, and role assignments in Roles and Permissions. Keep module-specific business relationships and financial records in their owning modules.

Do not begin with database-per-tenant infrastructure, a separate tenancy microservice, arbitrary hierarchy inheritance, or unrestricted cross-tenant administration. Introduce additional complexity only through an evidence-based architecture decision.

The long-term concurrency objective remains a planning target. This specification does not establish implementation, security certification, or proven capacity.

## 26. Related Specifications

- Project Overview
- System Architecture
- Technology Stack
- Module Boundaries
- Cross-Module Capabilities
- Authentication and Users
- Roles and Permissions
- Database Architecture
- Database Schema
- Data Ownership and Integrity
- API Standards and Contracts
- Event Architecture
- Privacy and Data Lifecycle
- Security Architecture
- Audit and Administration
- Jobs and HR-related workflows
- Finance and Economy
- Scalability and Capacity
- Testing Strategy

---

**End of Specification**

**Approval:** Pending explicit review.  
**Implementation Status:** Not implemented or verified by this document.
