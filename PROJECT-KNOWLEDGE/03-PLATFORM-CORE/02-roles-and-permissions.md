# Roles and Permissions Specification

**Document Status:** Draft  
**Approval Status:** Not Approved  
**Version:** 1.0  
**Document Type:** Platform Core Specification  
**Owner:** To Be Assigned  
**Last Updated:** 2026-12-12

**File Path:** `PROJECT-KNOWLEDGE/03-PLATFORM-CORE/02-roles-and-permissions.md`

---

## 1. Purpose and Scope

This document defines the platform-wide authorization model: how identities receive permissions, how those permissions are limited to resources and organizational contexts, and how every protected operation is authorized.

The design must support a growing ecosystem with new business modules, organizations, teams, workflows, resource types, and user responsibilities without requiring changes to the core authorization model whenever a new role is introduced.

The specification covers:

- Roles and role templates.
- Permission definitions and ownership.
- Scoped role assignments.
- Resource-level and contextual authorization.
- Role and permission administration.
- Delegation, temporary access, and approval controls.
- Module permission registration.
- Enforcement across synchronous and asynchronous operations.
- Revocation, caching, audit, and security testing.

It does not define authentication credentials, the authoritative organization hierarchy, module business workflows, subscription billing, or the final database/API implementation. Those remain with their owning specifications.

This document defines target requirements. It is not evidence that the system has been implemented, tested, or proven secure.

## 2. Design Goals and Non-Goals

### 2.1 Goals

The authorization system must be:

1. **Secure by default:** access is denied unless an applicable policy explicitly allows it.
2. **Role-extensible:** authorized administrators can create, update, assign, and retire roles through controlled data/configuration without changing application code.
3. **Permission-driven:** roles group permissions; they do not contain hidden business logic.
4. **Scope-aware:** permissions apply only within their authorized resource, organization, tenant, or platform scope.
5. **Module-extensible:** new modules can register their own validated permission definitions without redesigning the core role system.
6. **Auditable:** sensitive grants, changes, approvals, and revocations are attributable and reviewable.
7. **Consistent:** the same policy rules apply across APIs, background jobs, files, search, exports, and other access paths.
8. **Operationally simple:** the initial implementation avoids unnecessary policy languages, role hierarchies, microservices, and infrastructure.

### 2.2 Non-Goals

This specification does not require:

- A permanent hardcoded list of all roles.
- A separate authorization microservice in the initial modular monolith.
- An unrestricted user-defined policy scripting or expression engine.
- Arbitrary permission creation by ordinary users or organization administrators.
- Automatic inheritance of permissions through every organizational relationship.
- A universal administrator role with unrestricted access.
- A guarantee that future business requirements will never require new permission definitions or policy extensions.

## 3. Core Authorization Principles

### 3.1 Authentication Is Not Authorization

Authentication and Users establishes the identity of the requester. This specification determines what that identity may do.

A successful login, verified email address, verified phone number, subscription, creator status, or account age must not automatically grant privileged permissions.

### 3.2 Deny by Default

A protected operation must be denied when:

- No applicable grant exists.
- The role assignment is inactive, expired, or revoked.
- The permission is unknown, inactive, or incompatible.
- The resource scope cannot be validated.
- Required trusted context is missing.
- A required policy check fails.
- The authorization decision cannot be evaluated reliably.

Public access must be explicitly defined as a public-access policy, not an accidental absence of authorization.

### 3.3 Least Privilege

An identity receives only the permissions required for its assigned responsibilities and only within the necessary scope and duration.

### 3.4 Backend Is Authoritative

Frontend checks may hide navigation items or disable controls for usability. They are never security controls by themselves.

Every protected backend operation must independently enforce authorization.

### 3.5 Explicit Ownership

Each business module owns its resources, business rules, and module-specific permission definitions. Platform Core provides shared role assignment and authorization evaluation capabilities.

### 3.6 No Implicit Privilege

No privilege may be inferred merely from:

- Being the first registered account.
- A username, email address, display name, or user ID.
- A verified contact method.
- A subscription or payment.
- Creator, seller, employer, instructor, or other participation labels.
- Membership in an organization without an applicable permission assignment.

### 3.7 Simplicity and Stable Core

The core authorization contract should remain small and stable. New roles are configuration/data. New business actions require an approved permission definition and enforcement by the owning module; they must not require a redesign of role assignment or evaluation.

## 4. Authorization Model

The platform uses this conceptual model:

**Identity → Role Assignment → Permission → Resource Scope → Trusted Context → Decision**

| Concept | Responsibility |
|---|---|
| Identity | Human or machine identity making the request |
| Role | Named, reusable set of permissions |
| Role Assignment | Grants a role to an identity within a defined scope and period |
| Permission | Identifies an allowed action on a resource type |
| Resource Scope | Limits where the permission applies |
| Trusted Context | Supplies verified ownership, membership, account, risk, and workflow facts |
| Authorization Decision | Allows or denies one requested action on one resource/context |

A role is not an identity. A role is not a permission. A role assignment is not proof of resource ownership. A subscription entitlement is not an authorization grant.

## 5. Roles

### 5.1 Role Definition

A role is a named, managed collection of permission grants intended to represent a responsibility within a defined context.

Illustrative role names include:

- General User
- Organization Owner
- Organization Administrator
- Manager
- Team Lead
- Moderator
- Employer
- Recruiter
- Seller
- Instructor
- Learner
- Freelancer
- Support Agent
- Finance Operator
- Security Administrator

These are examples, not a fixed built-in role list. The actual catalog must be established through product and module specifications.

### 5.2 Dynamic Role Creation — Core Requirement

Authorized administrators must be able to create a new role without modifying application source code, database schema, or deploying a new application version, provided that the role uses permissions already registered in the permission catalog.

Role creation must support:

- Unique stable role identifier.
- Human-readable name and description.
- Owning context or role category.
- Selected approved permissions.
- Allowed assignment scope.
- Assignment/delegation constraints.
- Active or retired status.
- Optional role template reference.
- Creation, update, and audit metadata.

A newly created role must become usable through the same authorization evaluator as existing roles. No role-specific conditional code may be required.

This is a mandatory architecture acceptance criterion.

### 5.3 Role Categories

Roles may be classified for administration and discovery as:

- Platform-level roles.
- Organization-level roles.
- Team-level roles.
- Module-level roles.
- Resource/project-level roles.

These are classifications and scope constraints, not separate authorization engines.

A role's category must not independently grant permissions.

### 5.4 System-Defined and Custom Roles

**System-defined roles** are maintained by the platform and may be protected from unauthorized modification or deletion.

**Custom roles** are created by authorized administrators from the registered permission catalog.

Both must use the same permission evaluation and enforcement path.

A custom role must never grant a permission that its creator is not authorized to delegate.

### 5.5 Multiple Roles

One identity may hold multiple roles at the same time, including in different organizations or modules.

Each assignment is evaluated independently with its own scope and status. A role assigned in one organization must not grant access in another organization.

Where multiple valid grants apply, their permissions may contribute to the effective permission set, subject to all independent restrictions and contextual checks.

### 5.6 No Implicit Role Inheritance

The initial system must not use automatic role-to-role inheritance.

If a role needs additional permissions, an authorized administrator explicitly adds those permissions or uses a controlled role template.

This avoids hidden privilege expansion and makes permission reviews understandable.

If role inheritance is justified later, it requires a documented design with cycle prevention, deterministic evaluation, scope rules, and migration tests.

### 5.7 Role Templates

The platform may provide reusable role templates for common responsibilities.

A template is a starting configuration, not a live inheritance relationship unless explicitly designed and approved.

Changing a template must not silently alter existing custom roles or existing assignments.

### 5.8 Role Lifecycle

Proposed role states:

- Draft
- Active
- Disabled
- Retired

Only active roles may be newly assigned or used for new authorization grants.

Disabling or retiring a role must not delete its historical assignments or audit records. Existing access must be revoked or migrated through an explicit, auditable operation.

A role with active assignments must not be hard-deleted.

### 5.9 Role Revision and Change Impact

Role definitions must have a stable identifier and an auditable revision history. Editing a role's permission set must be an explicit, authorized change with a before/after record. The administration workflow should show affected assignments and permission changes before confirmation. High-risk changes may require independent approval.

Unless a separately approved migration is used, active assignments refer to the current active role definition; they must not retain hidden, stale copies of permissions. A role update therefore changes the effective permissions of its active assignments according to the approved change process. The change must invalidate affected authorization decisions and be auditable.

Historical revisions must remain available for audit and investigation. Retiring a role must preserve historical references and must not silently transfer its permissions to another role.

## 6. Permissions

### 6.1 Permission Definition

A permission is a stable identifier for an action that may be performed on a resource type.

Use a consistent namespaced key, such as:

- `profile.read`
- `profile.update`
- `post.create`
- `post.publish`
- `course.manage`
- `job.publish`
- `order.refund`
- `user.restrict`
- `role.assign`
- `permission.catalog.manage`

These examples do not establish the final catalog.

### 6.2 Permission Ownership

Every permission must have one authoritative owning module or platform capability.

Examples:

| Permission domain | Owner |
|---|---|
| Identity and account operations | Authentication and Users |
| Organization and membership operations | Organization and Tenancy |
| Social content and relationships | Social |
| Courses and assessments | Learning / Quiz |
| Job listings and recruitment | Jobs |
| Projects and contracts | Freelance Marketplace |
| Products and orders | E-commerce |
| Payments, ledger, refunds, and payouts | Finance and Economy |
| Shared authorization administration | Platform Core |
| Security operations and privileged controls | Security and Admin |

The permission catalog may index definitions from multiple owners, but it must not take over their business rules.

### 6.3 Permission Catalog

Every permission definition must include, as applicable:

- Stable immutable identifier.
- Unique namespaced key.
- Human-readable name and description.
- Owning module.
- Resource type.
- Supported action.
- Supported scope types.
- Risk classification.
- Definition version.
- Lifecycle status.
- Compatibility/deprecation metadata.

Permission identifiers must not be silently reused for a different meaning.

A permission key's meaning must remain stable. If the meaning changes materially, introduce a new permission definition and migrate roles deliberately.

### 6.4 Who May Create Permissions

Ordinary users and role administrators must not invent arbitrary executable permissions.

New permission definitions are introduced by the owning platform/module through a reviewed code or module-contract change, then registered and validated by the platform.

This distinction is intentional:

- **New role using existing permissions:** data/configuration only; no code deployment.
- **New permission for a new business action:** requires an owned, reviewed permission definition and server-side enforcement.
- **New module:** may register its own permission definitions through a validated module contract; it does not need a hardcoded addition to the central role engine.

### 6.5 Permission Granularity

Separate materially different operations, especially when risk differs.

For example, reading a financial record, creating a transaction, approving it, issuing a refund, and exporting financial data must not be collapsed into one unrestricted permission.

Avoid creating excessive permissions for trivial UI actions. Permission boundaries should represent meaningful security or business operations.

### 6.6 Permission Lifecycle

Proposed states:

- Registered
- Active
- Deprecated
- Disabled
- Retired

A deprecated permission must not be silently granted to new roles. Existing assignments must follow a documented migration or revocation plan.

Unknown, disabled, or retired permissions must never be interpreted as valid grants.

## 7. Resource Scopes

A permission defines what action may be performed. A scope defines where that action may be performed.

### 7.1 Scope Types

The platform should support these reusable scope types where valid for the relevant permission:

| Scope | Meaning |
|---|---|
| Self | The identity's own eligible resources |
| Assigned Resource | A resource explicitly assigned or shared with the identity |
| Team | Resources belonging to an authorized team |
| Organization | Resources within an authorized organization |
| Tenant | Resources within an authorized tenant boundary |
| Module Context | Resources governed by a particular module context |
| Platform | Explicitly authorized platform-wide resources or operations |

A permission definition must specify which scopes are valid. Not every permission supports every scope.

### 7.2 Scope Validation

Every scoped assignment must be validated against the authoritative owner of the scope.

For example, an organization administrator assigned in Organization A must not manage Organization B unless a separate valid assignment authorizes it.

A project collaborator must not gain access to every project in the organization merely by holding a project-scoped role.

### 7.3 Trusted Scope Context

Tenant, organization, team, and resource context must be derived or verified from trusted server-side data.

Client-supplied IDs are request selectors, not proof of membership or authority.

### 7.4 No Implicit Scope Expansion

Access must never silently expand from:

- Self to Team.
- Team to Organization.
- Organization to Tenant.
- Tenant to Platform.
- One organization or resource to another.

Each expansion requires an explicit authorized assignment or policy.

## 8. Contextual and Attribute-Based Conditions

Some decisions require trusted facts beyond role and scope.

Possible conditions include:

- Account status.
- Organization membership status.
- Resource ownership.
- Resource visibility.
- Assignment status and expiry.
- Required verification type.
- Subscription or feature entitlement.
- Workflow state.
- Required authentication assurance.
- Risk or security restrictions.
- Time-bound access conditions.

### 8.1 Controlled Conditions

The initial implementation must support a small, typed, allowlisted set of contextual conditions.

Do not permit arbitrary user-authored scripts, SQL fragments, executable expressions, or unrestricted policy code.

New condition types require review, validation, tests, and an owned implementation.

### 8.2 Trusted Attributes

Attributes must be loaded from their authoritative server-side owners.

A client must not be able to claim its own role, membership, ownership, verification, payment status, or risk status.

### 8.3 Missing or Invalid Attributes

If a required condition cannot be verified, the protected operation must be denied.

### 8.4 Workflow Conditions

The owning business module remains responsible for its workflow rules.

The shared authorization evaluator may consume a trusted workflow decision or state, but must not replace the module's business state machine.

## 9. Role Assignment and Delegation

### 9.1 Assignment Requirements

A role assignment must record:

- Stable assignment identifier.
- Target identity.
- Role identifier.
- Applicable scope and scope reference.
- Assigning actor or authorized system identity.
- Assignment status.
- Start and optional expiry time.
- Approval reference where required.
- Creation and update timestamps.
- Revocation actor, time, and reason where applicable.

Exact database fields and constraints belong in Database Architecture.

### 9.2 Assignment Authority

An actor may assign or revoke a role only if it has the specific delegation authority for that role and scope.

The actor must not grant permissions beyond the maximum permissions and scopes it is authorized to delegate.

A user who can manage ordinary membership must not automatically be able to assign privileged roles.

### 9.3 Self-Assignment and Self-Approval

Users must not grant themselves privileged permissions.

Where independent approval is required, the requester must not approve their own request.

### 9.4 Assignment Lifecycle

Proposed states:

- Pending Approval
- Active
- Suspended
- Expired
- Revoked

Only valid active assignments contribute grants.

Transitions must be authorized, auditable, and safe under concurrent updates.

### 9.5 Delegation

Delegated access must never exceed the delegator's own authority, scope, or remaining access duration.

Delegation must record the delegator, recipient, scope, permitted operations, and expiry.

Delegation must not create an indirect path to privilege escalation.

### 9.6 Temporary Access

Temporary assignments must include a bounded duration or expiry condition and must expire automatically.

Revocation must take effect promptly and must invalidate affected authorization decisions.

## 10. Authorization Decision Process

Every protected operation must be evaluated for the specific identity, action, resource, and trusted context.

The logical decision process is:

1. Identify the human or machine requester.
2. Validate authentication where required.
3. Check identity/account state and applicable security restrictions.
4. Establish trusted tenant, organization, and resource context.
5. Resolve the exact registered permission required by the operation.
6. Load applicable active role assignments.
7. Verify that a role grants the required permission.
8. Verify assignment scope against the target resource.
9. Verify ownership, membership, and sharing rules.
10. Evaluate required trusted attributes and workflow conditions.
11. Enforce independent restrictions and privileged-operation controls.
12. Allow only if every required check succeeds.

The implementation may optimize the sequence but must preserve its security properties.

### 10.1 Default Decision

No applicable grant means deny.

An unknown permission, invalid scope, missing context, inactive assignment, or unavailable mandatory policy source means deny.

### 10.2 Multiple Grants

Multiple valid roles may contribute permissions.

A grant from one role must not bypass a restriction imposed by account status, resource policy, tenant isolation, workflow state, or a mandatory security control.

### 10.3 Restrictions and Denials

The initial design should avoid a general-purpose user-editable explicit-deny policy language.

Instead, independent restrictions must be enforced as mandatory guardrails by their authoritative owners. Examples include suspended accounts, revoked memberships, blocked resources, legal restrictions, and security holds.

These guardrails always apply even if a role otherwise grants the action.

### 10.4 Ownership and Sharing

Role permission does not automatically prove ownership.

The owning module must validate ownership, sharing, visibility, and resource lifecycle rules where those rules are relevant.

### 10.5 Collection and Bulk Operations

Authorization applies to each resource in a collection or bulk operation.

The backend must filter or validate records before returning, changing, exporting, or processing them.

It must not fetch unrestricted data and rely on the frontend to hide unauthorized records.

## 11. Organization and Tenant Boundaries

Organization and Tenancy owns organizations, memberships, tenant context, and hierarchy. Roles and Permissions consumes verified context and evaluates permissions.

Requirements:

- Organization-scoped access requires a valid applicable membership or explicit relationship.
- Suspended, expired, or revoked membership must not grant access.
- Tenant context must be established from trusted server-side information.
- Parent-child hierarchy must not imply unrestricted access.
- Cross-tenant reads, writes, exports, search, file access, and background jobs must be prevented.
- Membership and permission changes must invalidate affected authorization decisions.

A user may have different roles in different organizations. No organization assignment may leak into another organization.

## 12. Privileged and Administrative Access

### 12.1 Privileged Permission Classification

High-risk permissions must be identified and classified, including operations that can:

- Manage platform-wide security settings.
- Assign or modify privileged roles.
- Change the permission catalog.
- Access sensitive identity or administrative data.
- Restrict or restore user accounts.
- Manage financial controls or high-risk transactions.
- Change module availability or critical platform configuration.
- Read or export sensitive audit information.

### 12.2 Stronger Controls

High-risk operations must support, as applicable:

- Strong authentication or recent reauthentication.
- Narrow permission and scope.
- Independent approval.
- Time-limited elevation.
- Detailed audit records.
- Rate limits and abuse monitoring.
- Periodic access review.
- Immediate revocation.

Exact authentication assurance requirements belong in Security Architecture and Authentication and Users.

### 12.3 Separation of Duties

Identity administration, security administration, finance operations, moderation, and organization administration must not automatically share unrestricted access.

Where a workflow requires independent approval, the initiating and approving actors must be distinct identities.

### 12.4 Break-Glass Access

Emergency access, if approved, must be a separate controlled process with:

- Restricted eligibility.
- Strong authentication.
- Explicit reason and incident/reference.
- Minimum necessary scope.
- Short duration.
- Immediate audit notification.
- Mandatory post-use review.
- Automatic expiry and revocation.

Emergency access must not become a permanent hidden superuser account.

### 12.5 No Universal Superuser

The normal operating model must not depend on an unrestricted superuser role.

Platform-critical permissions must be individually controlled and assigned through an auditable process. Initial account creation must never automatically confer permanent platform-wide authority.

## 13. Separation of Duties and Approval Workflows

Some operations require a second authorized actor or a formal approval workflow.

Potential examples include:

- Assigning highly privileged roles.
- Changing critical security policy.
- Changing financial approval controls.
- Approving sensitive refunds or payout actions.
- Performing high-risk account recovery or administrative overrides.

The owning domain defines which operations require approval. The authorization system verifies that the requester and approver have the required distinct permissions and identities.

Approval state must be revalidated at execution time. An approval must not remain valid after the underlying request, scope, policy, or target resource has materially changed.

## 14. Module Permission Registration

### 14.1 Module Ownership

Each business module owns its permission definitions and must enforce them at its own protected operations.

Platform Core provides common registration, role assignment, and evaluation mechanisms.

### 14.2 Permission Manifest

A module may declare permissions through a validated, versioned module contract or manifest.

A declaration should include:

- Stable permission key and identifier.
- Description.
- Owning module identifier.
- Resource type and action.
- Supported scopes.
- Risk classification.
- Definition version.
- Compatibility and lifecycle status.

### 14.3 Registration Is Not Authorization

A module's declaration does not automatically grant the permission to any identity.

A module must not grant permissions to itself, users, or other modules simply by registering a definition.

Permission assignment remains a separate authorized administrative operation.

### 14.4 Dynamic Module Lifecycle

The authorization system must not rely on a hardcoded permanent list of business modules.

When a module is registered, its permission definitions are validated and made available according to module lifecycle and compatibility policy.

When a module is disabled or retired:

- Its protected operations must no longer be available.
- Its permissions must not authorize inaccessible operations.
- Existing role assignments and audit history must be retained.
- Re-enablement must follow compatibility validation.
- Historical data must not be deleted merely because the module is disabled.

### 14.5 New Module Versus New Role

Adding a new role using existing permissions is a data/configuration operation.

Adding a new business action requires a new permission definition and implementation by the owning module.

Adding a new module requires its own business code and validated permission contract, but must not require redesigning the core role/assignment/evaluation model.

## 15. Entitlements and Feature Availability

Authorization and commercial entitlement are separate checks.

- **Permission** answers whether an identity is authorized to perform an action.
- **Entitlement** answers whether a feature, service, or usage allowance is available under an applicable commercial or access policy.
- **Availability** answers whether the module or feature is currently enabled and operational.

A protected operation may require all applicable checks to pass.

A paid subscription must not grant administrative permission or bypass ownership, privacy, or tenant isolation.

An entitlement must not grant unrelated module permissions.

Finance and the owning commercial module remain authoritative for payment, subscription, entitlement, and usage records.

## 16. Enforcement Across All Access Paths

Authorization must be enforced consistently across:

- REST, GraphQL, RPC, or other exposed APIs.
- WebSocket connections and individual messages/events.
- File uploads, downloads, previews, and signed URLs.
- Search results, filters, suggestions, and indexes.
- Reports, dashboards, and data exports.
- Bulk actions and batch imports.
- Background jobs, scheduled tasks, and queue consumers.
- Internal service-to-service calls.
- Administrative tools and support interfaces.
- Webhooks and external integrations.

A previously authorized connection or generated download URL must not remain usable beyond its approved validity and revocation policy.

Background jobs must carry an attributable service identity and only the minimum required scope. They must not silently execute as an unrestricted platform administrator.

## 17. API and Application Integration

The authorization capability should provide reusable application-level operations for:

- Resolving registered permissions.
- Evaluating an action against a resource and context.
- Creating and managing roles.
- Assigning and revoking roles.
- Managing assignment scope and expiry.
- Registering and validating module permission definitions.
- Reviewing effective permissions and role assignments.
- Recording privileged changes and approval outcomes.

These are capability requirements, not final endpoint names or API contracts.

### 17.1 Enforcement Rules

- Never trust role, permission, scope, or ownership values supplied by a client.
- Never rely only on frontend route guards or hidden controls.
- Validate access at the operation boundary, not only when loading a page.
- Recheck high-risk authorization at the point of execution.
- Use consistent shared authorization mechanisms without bypassing module business rules.
- Ensure internal calls have explicit service identity and authorization context.
- Avoid returning sensitive policy details in access-denial responses.

### 17.2 Decision Consistency

A decision must be bound to the relevant identity, permission, resource, scope, and policy context.

A decision for one resource must not be reused for a different resource merely because the user and permission are the same.

## 18. Data Model and Integrity Requirements

The final schema belongs in Database Architecture. The logical model must support:

- Role definitions.
- Permission definitions.
- Role-permission associations.
- Role assignments.
- Scope references.
- Assignment lifecycle and expiry.
- Approval/delegation records.
- Module permission registration and compatibility.
- Policy definition/version metadata where needed.
- Authorization audit records.

Integrity requirements:

- Stable immutable internal identifiers.
- Uniqueness constraints for role and permission keys within their defined namespaces.
- Valid foreign-key relationships.
- Valid role-permission combinations.
- Valid assignment scopes.
- No active assignment to an unavailable role.
- Safe concurrent updates and revocations.
- Transactional updates for security-sensitive multi-record changes.
- Historical audit preservation.
- Tenant-safe query constraints and indexes.

Do not store a role's full permission list redundantly on every user assignment. Effective permissions should be resolved from authoritative role-permission associations and applicable context.

## 19. Caching, Revocation, and Consistency

### 19.1 Initial Strategy

Begin with a straightforward database-backed authorization capability inside the modular monolith.

Do not add a separate policy service or distributed cache until measured requirements justify it.

### 19.2 Cache Safety

If decisions or permission data are cached, cache keys and validity must account for all relevant identity, permission, resource, scope, policy version, assignment, and context dimensions.

Do not cache a broad "user is admin" result as a substitute for resource-level checks.

### 19.3 Invalidation

Changes that must invalidate or refresh affected decisions include:

- Role permission changes.
- Role disablement or retirement.
- Assignment creation, suspension, expiry, or revocation.
- Scope changes.
- Membership changes.
- Account suspension or restriction.
- Resource ownership or sharing changes.
- Permission definition changes.
- Module disablement.
- Policy changes.

### 19.4 Revocation Guarantees

The implementation must define and test a measurable revocation propagation objective appropriate to the operation's risk.

High-risk operations must check current authorization at execution time or use an equivalently strong consistency mechanism.

A stale cache must never preserve revoked privileged access indefinitely.

### 19.5 Failure Behaviour

If mandatory authorization data or policy evaluation is unavailable, protected operations fail closed.

Public operations may proceed only under an explicit public-access policy.

## 20. Concurrency and Race Conditions

Authorization and the protected operation must be designed to prevent time-of-check/time-of-use gaps for sensitive actions.

For high-risk operations:

- Revalidate authorization as close as practical to the state change.
- Use appropriate database transactions and consistency controls.
- Ensure role revocation and sensitive operation ordering are deterministic.
- Prevent duplicate approvals or replayed privileged requests.
- Use idempotency controls where repeated requests could cause harm.
- Ensure background jobs recheck relevant authorization and lifecycle state before execution.

The exact transaction and isolation strategy belongs in Database Architecture and the owning module's implementation specification.

## 21. Audit, Monitoring, and Privacy

Sensitive authorization events must be attributable and reviewable.

Record, as applicable:

- Role creation, modification, disabling, and retirement.
- Permission definition and lifecycle changes.
- Role-permission changes.
- Role assignment, scope change, approval, suspension, expiry, and revocation.
- Delegation and temporary access.
- Privileged operations and break-glass use.
- Failed privileged authorization attempts.
- Policy and module permission registration changes.

Audit records should include actor, target, action, affected role/permission/resource, scope, timestamp, result, reason/reference, and correlation context where appropriate.

Audit records must be protected against unauthorized modification or deletion. Retention, access, and privacy rules must follow the relevant audit and data lifecycle specifications.

Never log passwords, access tokens, private credentials, or unnecessary sensitive personal data.

## 22. Threats and Abuse Cases

The design and tests must address at least:

- Broken object-level authorization (BOLA/IDOR).
- Broken function-level authorization.
- Privilege escalation.
- Unauthorized role or permission assignment.
- Self-assignment and self-approval.
- Cross-tenant data access.
- Forged tenant or organization context.
- Scope expansion.
- Stale authorization cache.
- Permission revocation races.
- Unauthorized bulk operations and exports.
- Search and file access leakage.
- WebSocket and background-job authorization gaps.
- Service identity over-privilege.
- Delegation abuse.
- Role/permission key collision or reuse.
- Disabled module permissions remaining effective.
- Audit tampering or missing attribution.

## 23. Testing and Verification Requirements

Automated tests must include:

### Role Extensibility

- Create a custom role using existing permissions without code changes.
- Assign it within a permitted scope.
- Verify that its permissions take effect through the common evaluator.
- Modify and retire it without deleting historical records.
- Verify that no role-specific application code is required.

### Permission and Scope

- Allow a valid permission in its valid scope.
- Deny the same permission outside that scope.
- Deny unknown, disabled, or retired permissions.
- Deny invalid scope combinations.
- Verify resource ownership and sharing rules.

### Multiple Roles and Restrictions

- Combine multiple valid role grants.
- Verify that independent restrictions still deny access.
- Verify that one organization's role does not grant access to another organization.
- Verify that role changes take effect according to the revocation objective.

### Privileged Operations

- Prevent self-assignment of privileged roles.
- Enforce independent approval where required.
- Enforce delegation limits and expiry.
- Verify break-glass expiry and audit review.
- Verify separation of duties.

### All Access Paths

- Test APIs, collections, search, exports, files, WebSockets, background jobs, and internal service calls.
- Test tenant isolation and concurrent permission revocation.
- Test cache invalidation and authorization-service failure.
- Test that frontend-only restrictions cannot be bypassed.

Security acceptance requires evidence from automated tests, code review, and appropriate security testing. Documentation alone is not proof.

## 24. Acceptance Criteria

The specification is ready for implementation planning only when the following requirements are addressed by the detailed designs.

- [ ] Roles are data/configuration-driven and not a hardcoded permanent list.
- [ ] Authorized administrators can create new roles using existing permissions without application code changes.
- [ ] Custom roles use the same evaluator as system-defined roles.
- [ ] Role assignments support multiple roles, explicit scopes, lifecycle, and expiry.
- [ ] Permission definitions have stable identifiers, clear ownership, and lifecycle rules.
- [ ] New permissions require reviewed definitions and owning-module enforcement.
- [ ] New modules can register permissions without changing the core role engine.
- [ ] No implicit role inheritance exists in the initial model.
- [ ] No self-assignment or unauthorized delegation of privileged access is possible.
- [ ] Backend enforcement covers all relevant access paths.
- [ ] Resource ownership and tenant isolation are independently enforced.
- [ ] Independent security restrictions override ordinary grants.
- [ ] Entitlements and module availability are separate from permissions.
- [ ] Revocation, cache invalidation, and high-risk execution-time checks are defined and tested.
- [ ] Sensitive operations are auditable and support required approvals.
- [ ] Authorization failures are secure by default.
- [ ] Automated tests cover allowed, denied, cross-scope, cross-tenant, and race-condition cases.

## 25. Open Decisions

The following details must be decided in the relevant specifications before implementation:

| ID | Decision | Status |
|---|---|---|
| AUTHZ-01 | Final database schema, indexes, and constraints | Open |
| AUTHZ-02 | Initial system-defined role templates | Open |
| AUTHZ-03 | Exact platform, organization, team, module, and resource scope references | Open |
| AUTHZ-04 | Organization hierarchy and any future inheritance requirements | Open |
| AUTHZ-05 | Initial allowlisted contextual condition types | Open |
| AUTHZ-06 | Privileged permission classification and stronger-authentication policy | Open |
| AUTHZ-07 | Operations requiring independent approval | Open |
| AUTHZ-08 | Delegation and temporary-access limits | Open |
| AUTHZ-09 | Measurable revocation propagation objectives by risk class | Open |
| AUTHZ-10 | Permission manifest format and compatibility rules | Open |
| AUTHZ-11 | Audit retention and access policy | Open |
| AUTHZ-12 | Authorization API and internal application-service contracts | Open |

These are implementation details and policy choices, not reasons to hardcode roles into the core.

## 26. Implementation Guidance

The recommended initial implementation is a centralized authorization capability within the modular monolith.

It should include:

1. A stable permission catalog with module ownership.
2. Data-driven role definitions.
3. Role-permission associations.
4. Scoped role assignments.
5. A common server-side authorization evaluator.
6. Typed, allowlisted contextual checks.
7. Independent mandatory security and lifecycle restrictions.
8. Auditable role and permission administration.
9. Explicit revocation and cache invalidation behaviour.
10. Automated tests across all access paths.

Do not introduce role inheritance, arbitrary policy scripting, a separate authorization microservice, or distributed caching at the beginning without a verified need.

The core model should remain stable while roles and assignments evolve through data. New business capabilities still require their owning modules to define and enforce the relevant permissions.

The long-term capacity objective must be validated through workload modelling, profiling, and load testing. This document does not claim implementation, security certification, or a proven concurrency level.

## 27. Related Specifications

- Project Overview
- System Architecture
- Platform Core Architecture
- Security Architecture
- Authentication and Users
- Organization and Tenancy
- Module Boundaries
- Module Lifecycle and Registry
- Cross-Module Capabilities
- Database Architecture
- API Standards and Contracts
- Audit and Administration
- Privacy and Data Lifecycle
- Testing Strategy
- Engineering and Security Quality Gates

## 28. Reference Standards and Guidance

Implementation and review should use current applicable guidance, including:

- OWASP Application Security Verification Standard (ASVS).
- OWASP Authorization Cheat Sheet.
- OWASP API Security guidance.
- NIST Digital Identity Guidelines where applicable.
- Applicable privacy, data protection, and security requirements in the platform's launch markets.

Exact versions and applicable obligations must be verified during implementation and launch review.

---

**End of Specification**

**Approval:** Pending explicit review.  
**Implementation Status:** Not implemented or verified by this document.
