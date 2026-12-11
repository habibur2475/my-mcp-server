# 29–33. Roles, Navigation, Branding, Ads and Additional Systems

## 29. Role and Permission System

The source defines layered roles and permissions rather than relying on a single user-selected role. The Platform Core combines RBAC + ABAC and checks resource ownership for each operation.

Role layers:
- **Base:** default identity-level capabilities for an ordinary account.
- **Capability:** role-based capabilities such as Creator, Seller, Instructor, Contributor or Freelancer, granted through an application/approval workflow where required.
- **Resource-scoped:** access limited to a particular organization, store, company, group, publication or other resource.
- **Entitlement:** plan/feature access granted by subscription, purchase or configured entitlement.
- **Staff:** Moderator, Support, Finance and Admin access, separated from ordinary user capabilities and protected by staff security controls.

Permission naming convention: module:resource:action. Examples from the source include stock:asset:read and stock:asset:upload. Permission assignments have scope and may have start/expiry/revocation metadata. Role applications and approvals are managed centrally.

Access principles:
- Do not trust a role supplied by the client.
- Derive actor identity from verified authentication context.
- Check permission and resource scope server-side for every operation.
- Staff actions are audited; sensitive staff/admin access requires MFA.
- Use least privilege, time-bounded elevated access and review/revoke workflows.
- Entitlements are separate from staff/user roles; a subscription does not grant staff authority.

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
