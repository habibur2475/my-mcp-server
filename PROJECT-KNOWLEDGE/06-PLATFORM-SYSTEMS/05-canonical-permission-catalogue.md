# Canonical Permission Catalogue — Draft / Source-Bounded

> **Status:** PARTIAL — this file records only permission identifiers explicitly named in Documentation v4.0 Section 29.3. It is not a complete endpoint/API permission inventory. Do not treat unnamed actions below as implemented permission codes.
>
> **Naming contract:** `module:resource:action`. Preserve the exact source examples, including `shop` as the module segment; do not silently rename it to the PostgreSQL schema name `commerce`.

## 1. Permission identifiers explicitly present in the source

| Permission ID | Source meaning | Source-stated role / scope context | Status |
|---|---|---|---|
| `quiz:quiz:publish` | Publish a quiz | Quiz Creator capability; publishing is subject to entitlement/limits and the source's review/fast-track controls. | SOURCE_EXAMPLE |
| `shop:product:update` | Update a product | Seller capability is tied to the Seller's own Store; product review and payout-hold controls apply. | SOURCE_EXAMPLE |
| `stock:asset:upload` | Upload a stock asset | Contributor capability; contributor assets enter upload review; ownership and KYC/Tax controls apply as described in the source. | SOURCE_EXAMPLE |
| `jobs:application:review` | Review a job application | The source defines Company-scoped Owner/Hiring Manager/Interviewer memberships. The exact mapping from each membership to this action is not specified. | SOURCE_EXAMPLE — SCOPE MAPPING OPEN |
| `wallet:payout:approve` | Approve a payout | Finance-authorized approval with two-person/maker-checker separation; ordinary Admin title alone is insufficient. | SOURCE_EXAMPLE — DUAL CONTROL REQUIRED |

## 2. Actions named in the source matrix, but without permission IDs

These are action requirements in Section 29.4, not approved permission identifiers. Assigning codes requires endpoint/action inventory, resource ownership and scope mapping, then review and tests.

| Source action | Source matrix context | Permission ID |
|---|---|---|
| Play Quiz / Report content | Member, Creator/Seller/Contributor, Moderator and Admin are shown as allowed in the illustrative matrix. | NOT DEFINED |
| Create / publish Quiz | Creator within entitlement/limits; Moderator review/takedown; Admin only by explicit grant. | NOT DEFINED beyond the publish example above |
| List Product / Fulfil Order | Seller's own Store; Moderator review/takedown; Admin only by explicit grant. | NOT DEFINED |
| Upload Asset / View own earnings | Contributor's own assets/account; Moderator review/reject in assigned scope. | Upload example exists; earnings ID NOT DEFINED |
| Lock / Move Thread | Own-thread close; Moderator in assigned scope/community. | NOT DEFINED |
| Approve payout | Finance with two-person approval. | `wallet:payout:approve` is the source example; implementation contract still OPEN |
| Write / Publish Article / View earnings | Own article; monetization only if Partner-approved; Moderator takedown/demonetize in assigned scope. | NOT DEFINED |

## 3. Authorization invariants

Every permission evaluation must be server-side and fail-closed. Allow only when:
1. The principal is authenticated and the account is active.
2. The resource exists and is not blocked/suspended.
3. Tenant/resource scope matches.
4. An explicit, current, non-expired grant covers the requested permission.
5. Entitlement and limits are satisfied.
6. All policy predicates pass (ownership, resource status, KYC, region, trust and workflow state).
7. Required step-up authentication or dual approval succeeds.

Explicit deny, invalid scope, conflicting grants, missing policy data or failed step-up/dual approval means Deny. Multiple grants are additive only inside their own scopes. There is no “highest role wins” rule. Entitlement alone never grants permission and a permission does not bypass a limit or legal policy.

### Grant and delegation safeguards

- A grant records scope and, where applicable, start time, expiry, revocation and approver.
- Users cannot grant themselves elevated access.
- Delegation may cover only permissions the grantor is authorized to manage and only within the same or narrower organization/resource scope; no self-elevation, cross-tenant grant, platform-staff/finance approval delegation or extension beyond the grantor's validity.
- Temporary elevation requires reason, approver, start/expiry, review and revocation.
- Staff break-glass is isolated, step-up protected and immutable-audited.
- Payout/fee-rule and similarly high-impact actions require distinct maker and checker principals.
- Role/grant changes emit `identity.access_changed`; cached grants must be invalidated or safely versioned.

## 4. Role model reference

The five layers remain separate:
1. Base Role: Guest, Member, Verified Member.
2. Capability Role: Quiz Creator, Forum Trusted/Expert, Seller, Contributor, Employer/Recruiter, Freelancer, Group/Page Admin, API Developer.
3. Resource-scoped Membership: Store, Company, Group/Page, Forum Category, Team Workspace memberships.
4. Entitlements: plan/purchase-derived limits and feature access; never permissions.
5. Staff Role: Support, Moderator, Reviewer, Finance, Admin, Super Admin.

Role acquisition must follow the source workflow table in `03-roles-navigation-branding-ads-additional.md`; merely registering an account does not grant a capability role.

## 5. Open items — do not guess

| Open item | Why it remains open | Evidence / approval needed |
|---|---|---|
| Full action inventory for every API route | Section 29 provides examples and an illustrative matrix, not exhaustive API contracts. | Complete endpoint/use-case inventory from each module owner. |
| Exact permission IDs for unnamed actions | The source does not name them. | Propose IDs from actual API operations; review and version the catalogue. |
| Scope mapping for each action | “Own Store”, “own assets”, assigned queue and Company memberships are examples, not a complete scope contract. | Resource ownership model, membership hierarchy and cross-tenant tests. |
| HR/People Operations, Instructor/Course Owner, Advertiser Account Member, Affiliate | These actors appear in later page/system material but are not fully defined in Section 29. | Explicit role, grant path, scope, field-level access and audit approval. |
| Authorization library / policy engine | Section 29.4 leaves library choice to ADR and contract tests. | ADR + proof of concept + contract/unit tests. Do not assume CASL, OPA, Cedar or OpenFGA. |
| Permission cache shape and invalidation | Source requires invalidation or safe versioning but does not define a complete cache key/schema. | Measured workload, threat review, revocation consistency tests and ADR. |
| Staff/root break-glass and emergency owner model | Staff roles are listed, but all operational root governance details are not fully specified here. | Separate privileged-access ADR and governance approval. |

## 6. Implementation gate

This draft is **not sufficient to authorize API implementation**. Before a route is released, its owner must provide: route/use-case identifier, HTTP method where applicable, permission ID, resource type, tenant/scope resolver, ownership rule, entitlement/limit check, policy predicates, step-up/dual-control requirement, audit event, denial behavior and automated tests. Missing any required mapping is deny-by-default and blocks release.
