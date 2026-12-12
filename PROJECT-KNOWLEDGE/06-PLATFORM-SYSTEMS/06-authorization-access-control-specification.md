# Authorization and Access-Control Specification

**Status:** Source-aligned specification; role grants, permission coverage and provider/session decisions remain partially OPEN.  
**Sources:** uploaded Documentation v4.0 (1).pdf Sections 7, 19, 29, 36, 37.6, 37.7 and 37.12.  
**Related:** [Roles, Navigation and Platform Systems](03-roles-navigation-branding-ads-additional.md), [Canonical Permission Catalogue](05-canonical-permission-catalogue.md), [API/Event/Webhook Contract Register](../05-DATA-ENGINEERING/05-api-event-webhook-contract-register.md).

## 1. Security model

Authentication establishes the identity of a principal. Authorization evaluates whether that principal may perform a specific action against a specific resource in a specific context. A signed-in user is not automatically trusted or permitted.

The platform uses additive RBAC roles combined with resource-scoped grants, ownership checks and ABAC-style policy predicates. Authorization is server-side, centralized in the Phase 0/1 NestJS in-process Authorization Module, and fail-closed.

The system does not use registration-time role selection as a grant mechanism, does not use a highest-role-wins rule, and does not treat frontend navigation visibility as a security boundary.

## 2. Five independent access layers

| Layer | Meaning | Grant source | Important restriction |
|---|---|---|---|
| Base role | Guest, Member, Verified Member | Account/verification lifecycle | Verification status does not grant module permissions by itself |
| Capability role | Quiz Creator, Forum Trusted/Expert, Seller, Contributor, Employer/Recruiter, Freelancer, Group/Page Admin, API Developer | Application, verification, approval or policy workflow | Capability is not unrestricted access to all resources/actions |
| Resource-scoped membership | Store, Company, Group/Page, Forum Category, Team Workspace membership | Resource owner or authorized organization administrator | Applies only to the named resource and allowed scope |
| Entitlement | Plan/purchase-derived limits and feature availability | Billing/entitlement system | Never grants permission; permission never bypasses limits |
| Staff role | Support, Moderator, Reviewer, Finance, Admin, Super Admin | Internal appointment and privileged-access governance | Separate from user capability roles; least privilege, MFA/step-up and audit |

A principal may hold multiple roles and memberships concurrently. Each grant records its source, scope, start time, expiry where applicable, approver, revocation state and version.

## 3. Role acquisition workflows

| Role | Source-defined acquisition path | Required controls |
|---|---|---|
| Quiz Creator | Immediate after verified email | New creators' quizzes receive automatic review; trusted creators may be fast-tracked under policy |
| Forum Expert | Reputation threshold or admin selection | Badge and scoped moderation privileges; threshold/policy owner approval |
| Seller | Application + KYC + Store setup | Store ownership, product review, payout hold and approved fee policy |
| Contributor | Application + approval of sample assets + KYC/Tax | Asset review queue and royalty level; source sample count is not an immutable constant |
| Employer/Recruiter | Company verification | Company membership, job-post limits and scam checks |
| Freelancer | Profile + skill verification | Jobs-scoped capability and contract/escrow gates |
| Moderator/Reviewer | Staff appointment or trusted-community appointment | Assigned category/queue scope; audit every action |
| Writer | Verified email | Limited initial distribution; spam/plagiarism controls |
| Partner Writer | Partner Program application; source starting criteria include original articles, KYC/Tax form and no policy strike | Earnings hold, quality review and monetization suspension policy |
| Publication Editor | Publication Owner invitation | Access only within that Publication; audit actions |

Source starting criteria must not be treated as production constants without owner approval. A grant workflow must define eligibility, evidence, reviewer, decision, scope, duration, revocation and appeal where applicable.

## 4. Canonical permission naming

Format: module:resource:action.

Only the following five identifiers are explicitly named in Section 29.3; they remain examples, not a complete permission system.

| Permission ID | Meaning | Scope/control |
|---|---|---|
| quiz:quiz:publish | Publish quiz | Quiz Creator capability; entitlement/limits and review controls |
| shop:product:update | Update product | Seller's own Store |
| stock:asset:upload | Upload stock asset | Contributor's own submission/asset scope; review and KYC/Tax controls |
| jobs:application:review | Review job application | Company-scoped membership; exact role-to-action mapping remains OPEN |
| wallet:payout:approve | Approve payout | Finance authorization and maker/checker separation |

Preserve shop as the source permission module segment; do not silently rename it to commerce. Do not invent permission identifiers for unnamed actions. The illustrative action matrix and the 483-page capability map are not a substitute for an approved operation-level permission catalogue.

## 5. Authorization decision algorithm

Evaluate every request in this order. A failed, missing, conflicting or unavailable required condition results in Deny.

1. Verify authenticated principal, token/session validity and active account status.
2. Confirm resource exists and is not blocked or suspended; use visibility-preserving behavior where policy requires.
3. Resolve tenant and resource scope from trusted server-side data, never from client claims alone.
4. Find an explicit, active, non-expired grant covering the exact action and scope.
5. Evaluate entitlement and quantitative limits.
6. Evaluate policy predicates: ownership, resource status, KYC state, country/region, trust state and workflow state.
7. Require step-up authentication or dual approval for sensitive actions.
8. Apply explicit deny, conflict and policy-outage rules; explicit deny wins.
9. Record required audit event and return the least revealing safe response.

No “highest role wins” behavior. Multiple grants can add permissions only inside their own scopes. Entitlement does not grant permission; permission does not bypass entitlement limits, law or workflow policy. Missing policy data must never default to Allow.

### Decision matrix

| Condition | Result |
|---|---|
| All required checks pass; no explicit deny | Allow |
| No authentication / invalid session | Deny (401 at API boundary) |
| Authenticated but missing grant | Deny |
| Wrong tenant/resource scope or ownership | Deny; do not leak protected resource existence |
| Expired, revoked or not-yet-active grant | Deny |
| Entitlement absent/exhausted | Deny according to endpoint contract |
| Resource suspended/blocked | Deny unless a separately approved review action is explicitly granted |
| Required KYC/region/trust/workflow predicate fails | Deny |
| Step-up or dual approval missing/failed | Deny |
| Explicit deny or conflicting policy | Deny |
| Policy engine/data unavailable | Deny; emit safe operational signal |

## 6. Scope and ownership model

Every protected operation must name its scope resolver and canonical resource owner.

- Global scope: only explicitly approved platform-level operations.
- Organization scope: organization membership and role are checked against the target organization.
- Resource scope: Store, Company, Group/Page, Publication, Forum Category, Workspace or other owned resource.
- Personal scope: the authenticated principal's own profile, assets, applications or account data.
- Queue scope: staff reviewer/moderator acts only on assigned queues/categories/cases.
- Finance scope: separate Finance grant and maker/checker rules; ordinary Admin title is insufficient.

A client-provided resource ID is a lookup input, not proof of ownership. Every read, update, export, delete, state transition and background job must enforce the same ownership/tenant boundary. Cross-module references use owner APIs/events and IDs; authorization must not be bypassed by internal service calls.

## 7. Delegation, temporary elevation and staff controls

- A grantor may delegate only permissions they are explicitly authorized to manage.
- Delegated scope must be the same or narrower than the grantor's scope.
- A grantor cannot self-elevate, grant platform-staff/Finance approval, change another tenant, or extend access beyond their own grant validity.
- Temporary elevation records reason, approver, start, expiry, review and revocation.
- Staff break-glass is isolated, step-up protected, reasoned, time-bound and immutably audited.
- Impersonation requires an approved, reasoned, time-bound and fully logged workflow; support cannot bypass MFA or impersonate informally.
- Maker and checker must be different principals for payout, fee-rule and similarly high-impact actions.
- Role/grant changes emit identity.access_changed; authorization caches must be invalidated or safely versioned.
- Revocation must be tested against in-flight requests, background jobs, tokens and cached grants.

## 8. Unresolved actor/grant paths

| Actor | Missing definition | Required owner decision |
|---|---|---|
| HR / People Operations | No complete HR staff role or field-level employee-record access model | HR/Product + Security/Privacy define org scope, sensitive fields, approvals, retention and audit |
| Instructor / Course Owner | LMS surfaces exist, but canonical role/acquisition path is not approved | Product/LMS define instructor verification, course ownership, learner-data scope and publish/review actions |
| Advertiser Account Member | Ads account membership and budget authority are not defined | Ads/Product/Finance define advertiser owner/member scopes, verification and billing authority |
| Affiliate | Affiliate pages and Growth records exist, but grant workflow is not approved | Growth/Finance define application, approval, attribution visibility, dispute and settlement boundary |
| Freelancer | Listed as Jobs capability; detailed grant/revoke criteria and scope remain incomplete | Jobs/Product define skill verification, contracts and access to buyer/customer data |
| Forum Trusted/Expert | Threshold and privileges are not fully quantified | Forum/Product define reputation policy, scope, review and revocation |

No actor receives access merely because a page exists or a label appears in the source.

## 9. Authorization cache and revocation

The source requires grant-cache invalidation or safe versioning but does not prescribe a concrete cache technology or cache key.

Before selecting a cache, define:
- Principal ID, tenant/resource scope and authorization-policy version in the cache identity.
- Grant version and resource state/version.
- TTL and revocation invalidation mechanism based on measured latency/security requirements.
- Behavior during invalidation delay, event loss and policy-store outage.
- No cross-tenant cache reuse.
- Tests for concurrent grant revocation, role change, suspended account/resource and in-flight operation.

No Redis dependency or cache duration is approved by this document.

## 10. Identity, session and device boundary

Identity Platform is the credential/MFA authority. The application database stores provider_code + provider_subject mapping, profile, consent/security events and minimum device metadata; it does not store passwords, MFA secrets or refresh tokens.

Bootstrap:
1. Verify signed token issuer, audience and expiry.
2. Map provider subject to internal principal.
3. Idempotently create/update internal user mapping.
4. Evaluate account and region status.
5. Establish application session only under the provider-documented and Security-approved model.

Before implementation, a Security ADR must choose and test server-session-cookie versus supported client-token model, cookie flags/CSRF, refresh/revocation behavior and step-up policy. Do not assume instant revocation or complete provider session-list support.

Device lifecycle: pending → active → revoked. Store opaque device reference, client type, last_seen, revoked_at and encrypted push token only where needed. Never store bearer/refresh tokens or unnecessary precise location. If the provider cannot enumerate all sessions, label the UI as recognized devices/activity, not all active sessions.

Recovery lifecycle: requested → proof pending → review/cooling-off where risk policy requires → completed/denied. No account/email/phone enumeration. Rate-limit attempts; notify verified old contact when safe. Email/phone/MFA and payout-destination changes require re-verification/step-up. Cooldown, proof strength and retention require Security/Privacy/Legal decisions; no durations are guessed.

## 11. Mandatory audit and security events

At minimum, define auditable events for:
- Role/grant created, changed, delegated, expired and revoked.
- Permission allow/deny for sensitive actions where policy requires decision evidence.
- Staff access, break-glass, impersonation and privileged export.
- Step-up requested/succeeded/failed.
- MFA/recovery/device/session lifecycle changes.
- Finance maker/checker approval and payout state transitions.
- Cross-tenant or repeated authorization-denial security signals.

Audit records must include actor (if known), action, target, scope/tenant, reason where required, timestamp, correlation ID, policy/grant version and safe outcome. Never store secrets or unnecessary PII in audit details. Append-only audit controls and retention are governed by the data-governance policy.

## 12. Required authorization test suite

| Test | Expected result |
|---|---|
| Owner accesses own resource | Allow only with explicit permission and valid policy |
| Same user accesses another tenant's resource | Deny |
| Staff accesses assigned queue | Allow only within assigned scope |
| Staff accesses unassigned queue | Deny |
| Multiple grants in separate scopes | Each grant applies only to its own scope |
| Explicit deny plus allow grant | Deny |
| Conflicting role/scope grants | Deny until conflict resolved |
| Suspended user or resource | Deny ordinary action |
| Expired/revoked/delegated grant | Deny |
| Entitlement exhausted | Deny or apply documented limit behavior |
| Missing KYC/region/trust data | Deny |
| Missing step-up | Deny |
| Maker equals checker | Deny |
| Cross-tenant IDOR attempt | Deny without existence leakage |
| Concurrent grant revocation | No unauthorized new operation after defined revocation boundary |
| Authorization store/policy unavailable | Deny; operational alert |
| Cached permission after revoke | Invalidated/version-rejected |
| Recovery token duplicate/expired/reused | Deny |
| Support attempts MFA bypass | Deny and audit |

## 13. Implementation acceptance gate

An API operation is ready for implementation review only when it has:
- Approved operation ID and owner.
- Exact permission ID and resource type.
- Trusted scope resolver and ownership rule.
- Grant lifecycle and revocation behavior.
- Entitlement/limit and policy predicate definitions.
- Step-up/dual-control and audit requirements.
- Denial behavior and safe error mapping.
- Unit, integration and cross-tenant/IDOR tests.
- Required Product, Security, Privacy and Finance approvals.

**Current conclusion:** The authorization model and decision sequence are documented. The five source permission IDs remain the only confirmed identifiers. The full operation-to-permission map, unresolved actor grants, authorization library ADR, identity session model and test execution remain OPEN. This document does not claim implementation or approval.
