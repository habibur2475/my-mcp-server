# 34–35. Development Roadmap, Success Checklist and Risks

## 34. Development Roadmap

The durations below are estimates from the source, not delivery commitments. Phase scope must be validated against team capacity, dependencies, legal gates and acceptance criteria.

| Phase | Estimated duration | Deliverables |
|---|---:|---|
| 0. Foundation | 7–9 weeks | Monorepo, Design System, App Shell (TopBar/Tabs/Nav), Identity, Gateway, Ports & Adapters structure, Wallet/Ledger/Entitlements skeleton, Admin Console + CMS + Config Center, CI/CD, observability, legal/privacy foundation; selected core stack only; Walking Skeleton (sign-up → profile → post → feed → notification); Cloud SQL/GCS/Identity Platform integration proof; outbox + Pub/Sub only if async use case exists; optional stack added individually only after trigger + ADR |
| 1. Social + Platform Core | 8–10 weeks | Profile, Feed, Comment, Friend, Notification, Media, Search v1, Messenger, Trust & Safety v1, Payout MVP (subject to legal/provider gate), House Ads + Boost |
| 2. Forum + Quiz | 6–8 weeks | Forum, Reputation, Quiz Builder/Play, Leaderboard, Moderation Toolkit |
| 3. Blog & Publishing | 6–8 weeks | Editor, Publish, Topics, Follow, SEO, Writer Studio, Paywall/Membership, Partner Program, Earnings Engine |
| 4. Tools | 3–4 weeks | Tool Plugin Framework + first 20 tools |
| 5. E-Commerce | 8–10 weeks | Catalog, Cart, Checkout, Payment, Seller Hub, Order, Dispute, Shipping |
| 6. Job Marketplace | 6–8 weeks | Job, Apply, Recruiter Pipeline, AI Match, Gigs |
| 7. Stock Media | 8–10 weeks | Catalog, Upload/Review Pipeline, Search, Licensing, Subscription/Credits, Contributor Payout |
| 8. Ads Platform & Scale | 8–10 weeks + ongoing | Full Auction, Ads Manager, Developer Platform, Visual Search and AI Studio, Mobile App, Security/Performance Audit |

### Roadmap guidance
- Economy core (Wallet, Ledger, Fee Engine, Entitlements and Payout) is part of Kernel in Phases 0–1 because Blog, Shop, Stock and Ads depend on it.
- Ads: Phase 1 House Ads + Boost; Phase 8 full auction and Ads Manager. Each module's ad-card variant is registered through its Manifest with that module's release.
- Legal, Privacy and Trust & Safety are mandatory before the first public launch.
- Release each phase's features behind feature flags (Beta → GA).
- Phase 0 gate: selected core Walking Skeleton is deployed, tested, monitored and rollback-tested. Optional tools are not Phase 1 gates.
- Suggested Phase 0/1 core team: 1–2 frontend, 2–3 NestJS/TypeScript backend, 1 DevOps/SRE (shared/part-time acceptable), plus UI/UX, QA and Product coverage. Go/Python/ML specialist only when a relevant feature/metric is demonstrated.

## 35. Success Checklist and Risks

### Success checklist
1. No module directly modifies Shell or another module's code; use Registry and public interfaces.
2. Every new feature starts with written Spec + API Contract + UI Wireframe.
3. Every feature is released behind a Feature Flag.
4. Record every major decision in an Architecture Decision Record (ADR).
5. Review technical debt weekly; automatically check dead code and unused dependencies.

### Risks and mitigations

| Risk | Mitigation |
|---|---|
| Building all modules simultaneously causes scope creep | Phase-based release and MVP-first delivery |
| Copyright/DMCA and payment legal complexity | Review queue, DMCA policy, Contributor KYC; start with original/verified content |
| Multiple languages increase complexity | Strict language policy and shared contracts |
| Moderation and spam | Report + rate limit from the first public release; AI-based filtering only after a later approved feature, privacy/bias review, evaluation, measurable benefit and ADR (not a Phase 0/1 Python/ML dependency) |
| Cost growth | Caching only when justified, CDN, autoscaling and cost dashboard |

The roadmap and estimates are source planning assumptions. They do not override the conditional/OPEN gates in Section 37.
