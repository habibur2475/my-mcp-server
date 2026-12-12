# Organization, HRMS and LMS — Conditional Workflow Specification

**Status:** Organization membership rules are source-defined; HRMS and LMS are conditional future scope, not Phase 0/1 commitments.  
**Source:** uploaded Documentation v4.0 (1).pdf Sections 29, 33, 36, 37.4, 37.10–37.11 and 37.21.  
**Related:** [Domain Boundaries and Data Ownership](../02-ARCHITECTURE/03-domain-boundaries-and-ownership.md), [Authorization Specification](../06-PLATFORM-SYSTEMS/06-authorization-access-control-specification.md), [UI State and Acceptance Tests](../07-IMPLEMENTATION/02-ui-state-and-acceptance-test-specification.md).

## 1. Organization and membership boundary

Existing identity.organizations and identity.organization_members define the tenant boundary. Company, Store and Team queries must include the correct organization_id/store_id scope and enforce authorization server-side.

### Organization lifecycle

draft → active → suspended / closed.

### Membership lifecycle

invited → active → suspended / removed.

### Invitation contract

- Invitation is single-use and uses a hashed token.
- Invitation has expiry, role/scope preview, accept/decline/revoke states and audit history.
- Expiry is an owner-approved configuration value; no fixed duration is assumed.
- Invite creation, acceptance, decline, expiry and revocation are idempotent and replay-safe.
- Invitation recipient must see the organization and minimum proposed role/scope before acceptance.
- A token is invalid after use, expiry or revocation.
- Membership activation is not proof that every role permission is valid; all operations still pass the authorization decision model.

### Membership and organization changes

Membership/role update, owner transfer, team move and offboarding emit versioned events. Removing a member revokes application access and assigned sessions/keys according to tested identity-provider capability.

- An organization cannot remove its last active owner.
- Ownership transfer requires step-up and explicit acceptance by the new owner.
- Role/scope changes are audited and invalidate or version cached grants.
- Cross-tenant membership and resource access are denied.
- No organization admin may grant permissions beyond their own delegation authority.

## 2. Organization workflow acceptance tests

| Scenario | Expected behavior |
|---|---|
| Invitation replay | A used invitation cannot create a second membership |
| Invitation expired/revoked | Accept denied; status and audit preserved |
| Invitation role/scope tampered | Server uses stored invitation scope; tampering rejected |
| Cross-tenant member/resource | Denied without protected-data leakage |
| Last active owner removal | Denied until valid ownership transfer |
| Ownership transfer | Step-up, new-owner acceptance, versioned event and audit required |
| Team/manager move | Effective-dated update; stale expectedVersion returns conflict |
| Offboarding | Membership revoked; access/session/key revocation follows tested provider support |
| Grantor attempts self-elevation | Denied |
| Concurrent membership revocation | New requests denied at documented revocation boundary |
| Invitation token logging | Token never appears in logs or analytics |

## 3. HRMS — conditional, not MVP

HRMS is a separate conditional module. It is not part of the current MVP and must not be scaffolded or enabled without Product approval, employment counsel review and Security/Privacy approval.

If approved, the source proposes:
- HR-owned schema.
- Minimal employee profile.
- Effective-dated employment, team and manager records.
- Workflow definitions, instances and tasks.
- Document references to restricted private storage.
- Separate, more strictly protected payroll/health/identity data.
- Joiner/mover/leaver, leave and request workflows.
- Employee self-view/correction workflow.
- Scope-limited HR roles and full audit.

### HR workflow state requirements

Every workflow transition records requester, approver, expectedVersion, timestamps, reason and audit reference. No self-approval for privileged access. History is not deleted; corrections are appended/versioned.

Payroll and benefits are excluded until employment/tax counsel approves a separate scope.

### HRMS release gates

- Product approves audience, feature scope and owner.
- Employment counsel approves employee/contractor model, records and market applicability.
- Privacy/Security approve field-level classification, access, retention, document storage and export/delete/legal hold.
- HR roles, separation of duties, manager hierarchy and approval policy are defined.
- Tenant isolation and access-revocation tests pass.
- Employee notice, self-view/correction and support process are approved.

### HRMS acceptance tests

Invite replay/expiry; tenant isolation; role escalation; manager-cycle prevention; self-approval denial; termination access revocation; approval conflict; immutable audit/history; sensitive-field access; export/delete/legal-hold behavior.

## 4. LMS — conditional future bounded context

LMS is not in the current product module list and is not a Phase 0/1 commitment. Product must approve audience, content rights, accessibility, instructor model, minors, certificate meaning, price/tax/payout and launch market before scaffolding.

If approved, a Learning-owned schema may own:
- Courses and immutable course_versions.
- Modules and lessons.
- Enrollments and idempotent lesson_progress.
- Assessments and assessment_versions.
- Attempts and answers.
- Certificates and review/audit records.

Do not duplicate canonical Quiz attempts or answer keys. If LMS reuses Quiz, call the Quiz public API/contract; no cross-schema join or direct write.

### Course lifecycle

draft → review → published → archived.

A published course version is immutable. Any edit creates a new version.

### Enrollment lifecycle

active → completed / withdrawn / expired under a disclosed and approved policy.

Progress is server-validated and idempotent; learner can resume from saved position. Assessment answer keys remain server-only. Scoring and retry rules are versioned. Certificate is unique to learner + course_version, verifiable and revocable with reason/audit.

### LMS financial boundary

- Certificates are not financial proof.
- Optional instructor earnings or paid enrollment settle through the existing Wallet ledger only, with approved rule version.
- Refunds/chargebacks and market-specific tax review are required before paid enrollment or earnings.
- No separate course/instructor cash balance is allowed.

### LMS release gates

Product approval of audience/scope; content rights; accessibility; instructor verification and grant path; minors/guardian policy; assessment integrity; certificate meaning/verification; data classification/retention; price/tax/payout and legal review; Wallet integration contract; support/appeal and operational owner.

### LMS acceptance tests

Version freeze; enrollment idempotency; progress replay; assessment tamper; retake rules; certificate duplicate/revoke/verify; deletion request; accessibility; refund/revenue reversal; learner/tenant scope; instructor permission denial; Quiz API contract compatibility.

## 5. Page ID mapping

The source Page Catalog includes:
- TP469ORG01 Organization Overview.
- TP470ORG02 People & Teams.
- TP471ORG03 Invite & Membership.
- TP472HRMS01 Employee Record.
- TP473HRMS02 HR Workflow Inbox.
- TP474LMS01 Learning Catalog.
- TP475LMS02 Course Detail.
- TP476LMS03 Course Player & Progress.
- TP477LMS04 Assessment.
- TP478LMS05 Certificate Detail.
- TP479LMS06 Instructor Course Studio.

The IDs and routes remain in the Page Catalog. Their existence does not mean HRMS/LMS are approved MVP scope. Mark conditional page families DEFERRED until product/market/security gates pass.

## 6. Ownership and unresolved decisions

| Decision | Owner | Required closure |
|---|---|---|
| Organization membership grant hierarchy | Product + Identity/Platform | Grantor authority, scopes, invite expiry config, owner transfer and revocation behavior |
| HRMS activation and data model | Product + HR + Employment counsel + Security/Privacy | Scope, hr schema ownership, sensitive fields, retention, employee rights and market approval |
| HR role catalogue | HR/Product + Security | Org-scoped roles, field-level access, approval separation and audit |
| LMS activation | Product + Learning owner | Audience, course/content rights, accessibility, instructor model, minors and roadmap |
| Instructor role and grant path | Learning/Product + Security | Verification, course ownership, review/publish and learner-data scope |
| Assessment/Quiz reuse | Learning + Quiz owners | API contract, versioning, attempts/answers ownership and compatibility |
| Paid enrollment/instructor earnings | Finance + Legal + Product | Market tax, refund, chargeback, Wallet ledger and payout policy |
| Certificate trust/meaning | Product + Legal/Operations | Issuer, criteria, verification, revocation and public disclosure |

**Current conclusion:** Organization membership lifecycle and security rules are documented. HRMS and LMS are fully described as conditional design directions with acceptance gates, not approved MVP modules. Their schema creation, role grants, paid workflows and implementation remain deferred until the named decisions close.
