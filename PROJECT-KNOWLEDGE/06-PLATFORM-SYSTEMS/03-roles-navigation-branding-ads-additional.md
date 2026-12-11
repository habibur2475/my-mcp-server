# 29–33. Roles, Navigation, Branding, Ads and Additional Systems

## 29. Role and Permission System

The platform uses additive, layered roles rather than a single role selected by the user at registration. The model combines RBAC with contextual policy checks (ABAC-style attributes) and resource ownership/scope checks. Authentication identifies the principal; the application authorization module decides what that principal may do.

### 29.1 Five role/access layers

1. **Base Role:** Guest → Member → Verified Member (email/phone/ID verification as applicable to the approved workflow).
2. **Capability Role:** Module-level capability such as Quiz Creator, Forum Trusted/Expert, Seller, Contributor, Employer/Recruiter, Freelancer, Group/Page Admin or API Developer. Assignment follows the relevant application/approval workflow.
3. **Resource-scoped Membership:** Membership bound to a specific resource, such as Store (Owner/Manager/Staff), Company (Owner/Hiring Manager/Interviewer), Group/Page (Admin/Moderator/Editor), Forum Category Moderator or Team Workspace (Owner/Admin/Member).
4. **Entitlements:** Plan/purchase-derived limits and feature access, for example stock.download.monthly=300 or quiz.create.max=50. Entitlements are not roles and do not grant permission by themselves.
5. **Staff Role:** Internal roles such as Support, Moderator, Reviewer (Content/Asset), Finance, Admin and Super Admin. Staff access is separately granted, scoped, audited and protected.

A person may hold multiple capability roles and scoped memberships at the same time. A grant must record its scope and, where applicable, start time, expiry, revocation state and approver. A user must never be allowed to grant themselves elevated access.

### 29.2 Role acquisition and controls

| Role | Grant / eligibility path in the source | Required control |
|---|---|---|
| Quiz Creator | Immediate after verified email | New creators' quizzes receive automatic review before publishing; trusted creators may be fast-tracked. |
| Forum Expert | Reputation threshold or admin selection | Badge and moderation privileges; privileges remain policy/scope controlled. |
| Seller | Application + KYC + Store setup | Product review, payout hold and level-based fee policy. |
| Contributor | Application + approval of 5–10 sample assets + KYC/Tax | Upload review queue and royalty level. The sample count is a source starting rule, not an immutable constant. |
| Employer/Recruiter | Company verification | Job-post limits and scam checks. |
| Freelancer | Profile + skill verification | Gig/contract escrow workflow. |
| Moderator/Reviewer | Staff appointment or trusted-community appointment | Limited to assigned category/queue; every action is audited. |
| Writer | Immediate after verified email | New writers receive limited distribution; spam/plagiarism checks apply. |
| Partner Writer | Partner Program application; at least 3 original articles, KYC/Tax form and no policy strike | Earnings hold and quality review; monetization may be suspended under policy. Criteria are source starting rules and require operational approval. |
| Publication Editor | Invitation by Publication Owner | Access only within that Publication; actions are audited. |

Granting a capability role does not automatically grant every action in that module. Resource ownership, organization/store/publication membership, entitlement, workflow state, region/KYC and other policy predicates still apply.

### 29.3 Permission naming and authorization decision

Permission format: `module:resource:action`.

Examples:
- `quiz:quiz:publish`
- `shop:product:update`
- `stock:asset:upload`
- `jobs:application:review`
- `wallet:payout:approve`

**Fail-closed, server-side decision rule:** Allow only when all required conditions pass:
1. The principal is authenticated and the account is active.
2. The resource exists and is not blocked/suspended.
3. The tenant/resource scope matches.
4. An explicit, current, non-expired grant covers the requested permission.
5. The relevant entitlement and limit are satisfied.
6. Every policy predicate (ownership, resource status, KYC, region, trust and workflow state) passes.
7. Required step-up authentication or dual approval succeeds.

Any explicit deny, invalid scope, conflicting grant, missing policy data or failed step-up/dual approval results in Deny. No “highest role wins” rule applies. Entitlement alone never grants permission; a permission does not bypass a plan limit or legal policy. Multiple grants are additive only inside their own scopes.

### 29.4 Authorization implementation boundary

- Phase 0/1 uses one in-process authorization module inside the NestJS modular monolith. Do not create a separate policy microservice.
- The authorization library is an OPEN technology decision: choose only after an ADR, a small proof of concept and contract/unit tests. Do not silently assume a specific policy engine.
- The module exposes one application-owned authorization interface to controllers/use cases. Domain modules must not implement conflicting permission rules independently.
- Every API operation checks authorization on the server. Frontend navigation/visibility is only a UX filter, never a security boundary.
- Tests must cover allow, deny, missing grant, expired/revoked grant, wrong tenant/resource scope, ownership failure, entitlement limit, conflicting grants, suspended resource, step-up failure and dual-approval failure.
- Permission grants, role changes, approvals, revocations and sensitive staff actions are auditable. Grant/revocation changes must invalidate or version-control any authorization cache.

### 29.5 Example permission matrix

This matrix is illustrative and must be expanded into the canonical permission catalogue and resource-scope rules before implementation. “Admin” still means an explicitly granted permission, not unrestricted access by title alone.

| Action | Member | Creator/Seller/Contributor (own scope) | Moderator (assigned scope) | Admin / authorized staff |
|---|---|---|---|---|
| Play Quiz / Report content | Allow | Allow | Allow | Allow |
| Create / publish Quiz | No | Allow within entitlement/limits | Takedown/review only if granted | Allow only with explicit grant |
| List Product / Fulfil Order | No | Own Store only | Takedown/review only if granted | Allow only with explicit grant |
| Upload Asset / View own earnings | No | Own assets/account only | Review/reject in assigned queue | Allow only with explicit grant |
| Lock / Move Thread | Own-thread close only | Own-thread close only | Assigned category/community only | Allow only with explicit grant |
| Approve payout | No | No | No | Finance-authorized maker/checker; two distinct principals |
| Write / Publish Article / View earnings | No | Own article; monetization only if Partner-approved | Takedown/demonetize in assigned scope | Allow only with explicit grant |

### 29.6 Staff security requirements

- Least privilege and time-bound elevated access.
- Impersonation only through an approved, reasoned, time-bound and fully logged workflow.
- Immutable audit trail for staff actions.
- Step-up authentication (MFA/2FA) for sensitive actions.
- Finance payout approval requires separation of duties/dual approval; ordinary Admin role alone must not bypass this control.
- Staff grants, review, expiry and revocation are centrally managed.

**Cross-reference:** Section 37.6 defines authentication/session lifecycle; Section 37.7 defines permission evaluation, conflict handling and delegation; Section 37.12 defines permission/IDOR acceptance tests. Section 36 Page Catalog must reference this canonical permission model rather than inventing page-specific roles.

## 30. Dynamic Navigation

The App Shell uses a TopBar, Module Tab Bar and module-specific contextual navigation. On mobile, show contextual Bottom Navigation; on desktop, use a contextual left sidebar and right Widgets Panel (Trending/Suggestions).

Module navigation is registered through the Module Manifest. The user can customize tab order and visibility; save the layout in user_preferences.tab_layout (JSONB) and synchronize it to the profile. Active tab is highlighted and auto-centered. Use horizontal overflow/scroll-snap and dnd-kit for customization. Route prefetching and module-level code splitting improve transitions; preserve scroll position/state when switching tabs.

Navigation must respect permissions and feature flags. Hiding a tab is not an authorization control; APIs still enforce permissions.

## 31. Branding and Color System

The source calls for a token-based design system: color, spacing (4px grid), radius, shadow and typography via CSS variables. Support Light, Dark and High-contrast themes. Fonts specified: Inter for UI, Plus Jakarta Sans for headings, Noto Sans family fallback for Bengali, Arabic, Devanagari and other scripts. Use font-display: swap.

Shared UI components include Button, Input, Select, Modal, Drawer, Toast, Tabs, Card, Ads Card, Avatar, Badge, Skeleton, Table, DataGrid, Chart, RichTextEditor, ImageUploader, InfiniteList, EmptyState and ErrorState.

Every list needs Skeleton Loading, Infinite Scroll/Virtualization, Empty State and Error + Retry states. Support accessibility and responsive layouts.

## 32. Ads Platform

The source describes a phased advertising system:
- Phase 1: House Ads + Boost, not a full auction.
- Later phase: full Ads Manager/auction and broader self-serve capabilities.
- Each module registers its ad-card variant/placement through the Module Manifest.
- Ad placement, cadence, frequency, floors, age/region eligibility and attribution windows shown in examples are illustrative only; disabled by default and not approved values.
- Keep initial decision logic in a NestJS module. Do not create a Go ad-decision service or numeric latency target without measured need.
- AdDemandPort allows the platform's own ad server by default and optional Google Ad Manager/Prebid adapters if justified.

The later implementation specification adds required safeguards: market/legal/privacy/Finance approval before paid or personalized delivery; explicit sponsored disclosure; budget reservation and idempotency; event deduplication/validation; billable-event definitions; ledger-based charges/refunds/adjustments; user hide/report/“why shown” controls; audit trail; contextual/minimal privacy default; no sensitive-category or child targeting until explicit legal/consent review. Ad events alone do not debit a wallet.

## 33. Additional Systems Required for Completeness

| System | Why it is needed | Main capabilities | Indicative phase in source |
|---|---|---|---|
| Trust & Safety Suite | UGC + payments create abuse risk | Reports/appeals, auto-moderation, child safety, spam/scam detection, transparency report | 0–1 |
| Support & Help Center | Marketplace disputes are inevitable | Ticketing, live chat, dispute center, knowledge base, SLA | 1–4 |
| Unified Inbox | Buyer–Seller, Recruiter–Candidate, Contributor–Support conversations | Context-linked threads built on Messenger | 1 |
| Unified Reviews & Reputation | Trust across the ecosystem | Product/Seller/Employer/Contributor reviews, verified badge, fake-review detection | 2–5 |
| Identity Verification (KYC) | Verify sellers/contributors/employers | KycPort; provider examples are not a provider selection; tiered verification | 2–4 |
| Admin Console & CMS | Operational control | Role-based admin, banners, announcements, static-page CMS, Config Center, audit | 0 |
| Growth & Retention | Acquisition and retention | Onboarding, referral, lifecycle email/push, share cards, programmatic SEO | 1–3 |
| Developer Platform | Extend ecosystem | Public API, OAuth apps, webhooks, SDK, future plugin/app marketplace | 5–7 |
| Data & Experimentation | Data-driven decisions | Event taxonomy, A/B testing, warehouse, BI dashboard, cohort | 0–ongoing |
| Privacy & Data Governance | Market-specific obligations | Consent, data-subject request automation (export/delete), retention policy, DPA | 0–ongoing |
| IP & Legal Framework | Stock/UGC risks | DMCA agent, repeat-infringer policy, ToS/Privacy/License/Marketplace/Ad policies, tax review | 0–2 |
| Search Relevance & Discovery | Search quality supports discovery | Synonyms, spell correction, query understanding, personalization, taxonomy | 1–ongoing |
| Reliability & DR | Operational trust | SLO, incident process, status page, DR drills, multi-region plan | 0–ongoing |
| FinOps | Cost control | Cost dashboard, budget alert, unit economics per user/download | 1–ongoing |
| Mobile Apps | Retention | PWA first; React Native (Expo) later | 7 |

The phase labels are roadmap guidance from the source, not independent approval to implement every system.
