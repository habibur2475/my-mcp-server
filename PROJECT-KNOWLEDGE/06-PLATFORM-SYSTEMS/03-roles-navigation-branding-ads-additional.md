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


### 29.7 Role types requiring explicit approval

The Page Catalog and later Section 37.4 additions reference some actors not yet defined as canonical capability/staff roles in this section. They are OPEN and must not be silently granted or implemented:

| Referenced actor | Current gap | Required decision before implementation |
|---|---|---|
| HR / People Operations | HRMS employee-record and workflow pages exist, but no HR staff/capability role or field-level permission model is defined here. | Define organization-scoped HR roles, sensitive-field access, approval/delegation and audit rules. |
| Instructor / Course Owner | LMS instructor studio exists, but Instructor is not included in the canonical capability-role list or acquisition workflow. | Define instructor verification, course ownership, review/publish permissions and learner-data boundaries. |
| Advertiser Account Member | Ads Manager pages exist, but advertiser account membership/roles are not defined in the five-layer role examples. | Define advertiser owner/member roles, campaign/budget scope, verification and billing authority. |
| Affiliate | Affiliate dashboard/pages exist, but an approved Affiliate grant path is not listed in the role-acquisition table. | Define application/approval, account scope, fraud/self-referral controls and payout eligibility. |

These can be implemented as scoped capability or resource-membership grants if approved; do not add a new global Base Role for each. Exact role codes and permission IDs require an ADR/permission-catalogue update and tests.

## 30. Dynamic Navigation

The App Shell uses a TopBar, Module Tab Bar and module-specific contextual navigation. On mobile, show contextual Bottom Navigation; on desktop, use a contextual left sidebar and right Widgets Panel (Trending/Suggestions).

Module navigation is registered through the Module Manifest. The user can customize tab order and visibility; save the layout in user_preferences.tab_layout (JSONB) and synchronize it to the profile. Active tab is highlighted and auto-centered. Use horizontal overflow/scroll-snap and dnd-kit for customization. Route prefetching and module-level code splitting improve transitions; preserve scroll position/state when switching tabs.

Navigation must respect permissions and feature flags. Hiding a tab is not an authorization control; APIs still enforce permissions.

### 30.1 Navigation layers and resolution

- **L1 — Module Tabs:** horizontally scrollable tabs below the TopBar; identify the active module; customizable reorder/hide/pin, active accent and badges.
- **L2 — Contextual Navigation:** mobile Bottom Bar; tablet/desktop contextual left Sidebar; maximum five primary items and changes when L1 changes.
- **L3 — In-page Navigation:** local sub-tabs, filters and breadcrumbs; remains inside the page/module rather than becoming Shell navigation.

When a user selects an L1 tab, the Shell reads its Module Manifest, updates the module/theme token, renders the permitted L2 navigation, restores that module's last route and scroll position, then prefetches the next likely page. Skeleton precedes content.

Resolved navigation formula:

resolvedNav = ManifestNav ∩ (Role ∧ Entitlement ∧ FeatureFlag ∧ Region) → AdminDefaultOrder → UserOverride

Admin controls include default tab order, module enable/disable by region/plan/role, “New” badges, A/B tests and announcement chips.

### 30.2 Detailed navigation UX and accessibility

- L2 has 3–5 items, each with a persistent icon and label; active item uses the module accent and may show unread/cart/notification badges.
- Re-tapping the active item: first scrolls to top; a subsequent tap refreshes; if not at the module root, return to the root as specified by the module interaction.
- Optional context-aware Create (+): Social=Post, Quiz=Create Quiz, Forum=Ask, Shop=List Product, Jobs=Post Job, Stock=Upload.
- On downward scroll, TopBar may compact and L2 may hide; upward scroll restores them. L1 remains sticky.
- Tab overflow uses edge fade and desktop arrows; auto-center the active tab and show a one-time swipe hint to new users.
- Hidden tabs remain reachable through More; at least one module tab must remain visible.
- Role-aware entries use manifest requirements (Seller → Seller Hub, Contributor → Contribute, Employer → Hiring). This is display logic only; API authorization remains mandatory.
- Deep links use /{module}/{...}; browser Back follows the module history; shared URLs remain canonical.
- Accessibility: tablist/tab semantics, aria-current, arrow/Home/End keyboard navigation, visible focus, 44px+ touch targets and reduced-motion support.
- Desktop shortcuts: g + module key, / for Search, c for Create and ? for shortcut help.


## 31. Branding and Color System

The source calls for a token-based design system: color, spacing (4px grid), radius, shadow and typography via CSS variables. Support Light, Dark and High-contrast themes. Fonts specified: Inter for UI, Plus Jakarta Sans for headings, Noto Sans family fallback for Bengali, Arabic, Devanagari and other scripts. Use font-display: swap.

Shared UI components include Button, Input, Select, Modal, Drawer, Toast, Tabs, Card, Ads Card, Avatar, Badge, Skeleton, Table, DataGrid, Chart, RichTextEditor, ImageUploader, InfiniteList, EmptyState and ErrorState.

Every list needs Skeleton Loading, Infinite Scroll/Virtualization, Empty State and Error + Retry states. Support accessibility and responsive layouts.


### 31.1 Module accent tokens and design rules

| Role / module | Initial token | Intended use |
|---|---|---|
| Brand Primary | Indigo #4F46E5 | Logo, global CTA and TopBar |
| Neutral Ink | Slate #0F172A → #F8FAFC | Text, surfaces and borders; neutral remains dominant |
| Social | Blue #2563EB | Social module accent |
| Quiz | Violet #7C3AED | Quiz module accent |
| Forum | Teal #0D9488 | Forum module accent |
| Shop | Orange #EA580C | Shop module accent |
| Jobs | Green #16A34A | Jobs module accent |
| Stock Media | Rose #DB2777 | Stock module accent |
| Tools | Graphite #475569 | Tools module accent |
| Blog | Gold #CA8A04 (text: #A16207) | Blog module accent |
| Semantic | Success #15803D; Warning #B45309; Danger #DC2626; Info #0369A1 | Status only, always paired with icon/label |

These are initial source tokens, not proof of accessible contrast. Verify every foreground/background pair in the actual component states before release.

Design rules:
1. 60/30/10 is a visual starting ratio: neutral/surface-brand/accent; do not treat it as a rigid per-component requirement.
2. Generate consistent accent scales in OKLCH with 50–950 tints/shades; verify contrast after generation.
3. Meet WCAG 2.2 AA contrast: normal text ≥4.5:1; large text and relevant UI components ≥3:1. Choose black/white text over accents only after contrast testing.
4. Never use color as the only signal; pair with icon, label or pattern.
5. Keep accents to active tabs, primary actions, links, chart series and focus rings; do not flood card backgrounds with accent colors.
6. Dark mode uses a separate surface scale (source examples #0B1020 → #1E293B); elevation uses lighter surfaces; adjust accents for contrast.
7. Sponsored/Ad labels use neutral styling and explicit “Sponsored” text, not module brand color.

Dynamic theming uses the Shell's data-module attribute to set CSS variables such as --accent-500, --accent-600 and --accent-soft. Components consume tokens, not module-specific hard-coded colors.

### 31.2 Typography, icons, shape and motion

- UI font: Inter; Heading/Display: Plus Jakarta Sans (or Sora, to be decided); Code: JetBrains Mono; fallback: Noto Sans for Bengali, Arabic and Devanagari. Type scale: 12/14/16/20/24/32/48; line-height 1.4–1.6.
- Select one icon library (Lucide or Phosphor — decision still open), 24px grid, 1.5px stroke and one distinctive glyph per module.
- Use a 4px spacing grid, 8/12/16px radius and two card-elevation levels.
- Motion: 120–240ms ease-out; tab switch cross-fade + subtle slide; honor prefers-reduced-motion.
- Keep illustration style consistent; use branded empty/error-state illustrations and inclusive real-world photography.
- Brand asset set: primary/mono/icon-only logos, safe area, favicon, OG-image generator, app icon, brand guideline PDF and Figma library.

## 32. Ads Platform

The source describes a phased advertising system:
- Phase 1: House Ads + Boost, not a full auction.
- Later phase: full Ads Manager/auction and broader self-serve capabilities.
- Each module registers its ad-card variant/placement through the Module Manifest.
- Ad placement, cadence, frequency, floors, age/region eligibility and attribution windows shown in examples are illustrative only; disabled by default and not approved values.
- Keep initial decision logic in a NestJS module. Do not create a Go ad-decision service or numeric latency target without measured need.
- AdDemandPort allows the platform's own ad server by default and optional Google Ad Manager/Prebid adapters if justified.

The later implementation specification adds required safeguards: market/legal/privacy/Finance approval before paid or personalized delivery; explicit sponsored disclosure; budget reservation and idempotency; event deduplication/validation; billable-event definitions; ledger-based charges/refunds/adjustments; user hide/report/“why shown” controls; audit trail; contextual/minimal privacy default; no sensitive-category or child targeting until explicit legal/consent review. Ad events alone do not debit a wallet.


### 32.1 Native ad delivery contract

1. A module feed/list API request arrives (for example, GET /social/feed?cursor=...).
2. Feed Service reads an Admin-configured Ad Slot Plan.
3. The NestJS AdDecision module filters eligible campaigns by targeting policy, budget, pacing, frequency cap and policy status. A sample auction score is Bid × Predicted CTR × Quality; the model/weights are not approved constants.
4. The winning ad returns in the module's card schema as a sponsored variant and is inserted server-side into the feed response; do not require a separate client fetch.
5. The module's own UI component renders it. Impression/click/hide/report use versioned event contracts. Viewability thresholds, time windows and analytics sink require product/privacy approval and measured volume.
6. Pacing, billing and fraud checks update from validated events.

### 32.2 Module ad formats

| Surface | Ad formats described by the source |
|---|---|
| Social | Promoted post (text/image/video/carousel), Story Ad, Page Promotion |
| Quiz | Sponsored/Branded Quiz, Prize Sponsor |
| Forum | Promoted Thread/Announcement, Sponsored Category Banner |
| Shop | Sponsored Product/Store, Search Ad |
| Jobs | Promoted/Featured Job, Company Spotlight |
| Stock Media | Sponsored Asset/Collection, Contributor Spotlight |
| Tools | Sponsored Tool/App Listing |
| Global Search | Sponsored Result |
| Blog | Promoted Article, in-article native slot, Sponsored Newsletter |
| Optional | Rewarded Video and limited Interstitial; not enabled by default |

Boost is the simplest campaign entry point: the owner selects an existing post/product/job/asset/quiz, then audience, budget and payment. This does not bypass ad review, payment/provider eligibility or legal gates.

### 32.3 Placement configuration and administration

The source's example placement object (module, surface, enabled, firstAdAfter, pattern, minGapItems, maxAdsPerSession, floorCpm, exclude, regions, fallback) describes configuration shape only. Its sample cadence, caps, CPM floor, age and region values are unapproved placeholders. Ads remain OFF by default until product, privacy, legal and Finance approvals plus a measurement plan exist.

Configuration is scoped by Module × Surface × Plan × Region × Role, supports feature-flag/config changes and A/B testing. Prohibited placements include Checkout, Payment/Wallet, Messenger Chat, Account/Security Settings and children's accounts.

Admin capabilities: global kill switch; module/surface enable/disable; cadence/density caps; floor price; house-ad fallback; AI+human review queue; advertiser verification; blocked categories/keywords/domains; brand-safety rules; fill rate/eCPM/CTR/revenue per session/hide-report rate/retention reporting; credit limits, refunds/make-goods, invoices and tax controls.

### 32.4 Advertiser controls, user controls and policy

- Campaign structure: Campaign → Ad Set → Ad; objectives may include awareness, traffic, engagement, leads, sales, applications and downloads.
- Targeting is future/disabled by default. Use contextual/minimized signals only after market/privacy review. Do not enable age, sensitive-category, behavior/module-interest, custom/lookalike, retargeting or cross-site-ID targeting until Legal/Privacy approves purpose/consent, age/region controls, opt-out and retention evidence.
- Budget/bidding options described by the source include daily/lifetime budget, CPM/CPC/CPA, auto-bid, schedule and frequency cap; these are product options, not approved launch settings.
- Creative uses module-specific templates and live preview; A/B variants require approved measurement.
- Reporting may include impressions, reach, clicks, CTR, conversions, CPA, spend and frequency; export/API is a later advertiser capability.
- User controls include “Why am I seeing this ad?”, Hide/Report and ad-topic/personalization preferences. Personalization/retargeting stays disabled by default, with consent/opt-out withdrawal history and contextual fallback.
- Pro/Team ad-free entitlement must be enforced server-side.
- Prohibited ad content includes fraud, misinformation, adult content, weapons/drugs, illegal products and hate content; landing pages require review.
- Invalid traffic handling must be idempotent, deduplicated, server-side and auditable. Do not automatically refund solely on an unreviewed model decision.
- Sponsored label and advertiser identity must be clear. Ad-library/archive/retention obligations depend on the approved market legal matrix.
- AdDemandPort defaults to the platform's own ad server; Google Ad Manager/Prebid are optional adapters only if justified.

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


### 29.8 Canonical permission catalogue status

The source-named permission examples and the actions shown in the Section 29.5 matrix are tracked in [`05-canonical-permission-catalogue.md`](./05-canonical-permission-catalogue.md). Only the five permission IDs explicitly named by the source are marked `SOURCE_EXAMPLE`; unnamed matrix actions remain `NOT DEFINED`. This draft is intentionally not a complete API authorization contract. Each API route/use case must be mapped to an approved permission ID, resource scope, ownership rule, entitlement/policy checks, audit event and tests before release.
