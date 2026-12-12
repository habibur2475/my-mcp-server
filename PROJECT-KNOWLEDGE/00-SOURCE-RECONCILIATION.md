# Source-to-GitHub Reconciliation — Documentation v4.2

**Current review source snapshot:** uploaded `Documentation v4.0 (1).pdf` (117 pages; internal title/version `PROJECT_CONTEXT.md v4.2`). The checked-in `Documentation v4.0.docx` is an earlier repository reference snapshot.  
**Internal source title/version:** `PROJECT_CONTEXT.md v4.2`  
**Repository:** `habibur2475/my-mcp-server`  
**Baseline audited:** `main`  
**Working branch:** `docs/reconcile-v4.2`  
**Audit status:** Sections 1–37 have source-parity reviews recorded. Section 36's 466 original Page Catalog rows were visually checked against source PDF pages 61–103; the 17 append-only Section 37.4 additions were separately checked. All 483 Page IDs are present exactly once and the traceability/capability maps have identical ID sets and page names. See the live [Source Section-by-Section Closure Register](00-SOURCE-SECTION-CLOSURE.md).

## Current PDF reconciliation pass — 12 Dec 2026

- Source snapshot: uploaded `Documentation v4.0 (1).pdf`, 117 pages, internal title/version `PROJECT_CONTEXT.md v4.2`.
- Sections 1–35: source-parity review recorded in the closure register.
- Section 36: all 466 original rows (`TP001–TP466`, PDF pages 61–103) were visually checked for names, routes, features and design; the 17 append-only Section 37.4 additions (`TP467–TP483`) were separately checked. All 483 IDs are present exactly once in the 12 category files.
- Section 37: all subsections 37.0–37.21 have source-parity reviews recorded; implementation, test execution, legal/provider approvals and owner decisions remain separate open gates.
- No code implementation, PR creation or merge to `main` is part of this documentation pass.

## 1. Source-of-truth rules

1. For this reconciliation pass, use the uploaded `Documentation v4.0 (1).pdf` as the source snapshot for product intent and decisions unless the user approves a change. The checked-in DOCX is an earlier reference snapshot; the linked Google Docs document remains the living source pointer, but its current contents were not independently fetched during this pass.
2. The filename says v4.0, but the document's internal title says PROJECT_CONTEXT.md v4.2. Preserve this discrepancy in document control; do not silently rename the source version.
3. Do not add tools, services, providers, scale promises, legal conclusions, or security mechanisms merely because they are fashionable.
4. Preserve the source's Phase 0/1 lean-stack restrictions. Conditional technologies require a real feature trigger, measurable evidence, an owner, security/privacy/cost review, an ADR, and acceptance tests.
5. Distinguish DECIDED, CONDITIONAL, and OPEN/TBD. Never convert an assumption into an approved production requirement.
6. Where the source is silent, mark the decision as OPEN/TBD and identify the required owner/evidence rather than inventing a value.

## 2. Current repository structure

The repository groups the 37 numbered source sections into topic files:

| Source sections | Current GitHub location | Initial status |
|---|---|---|
| 1–2 | `01-FOUNDATION/` | Present; grouped into two files |
| 3–5 | `02-ARCHITECTURE/` | Present; 3–4 grouped, 5 separate |
| 6–7 | `03-PLATFORM-EXPERIENCE/` | Present; grouped into two files |
| 8–15 | `04-MODULES/` | Present; grouped into three files |
| 16–23 | `05-DATA-ENGINEERING/` | Present; grouped into two files |
| 24–33 | `06-PLATFORM-SYSTEMS/` | Present; grouped into four files |
| 34–35 | `06-PLATFORM-SYSTEMS/04-roadmap-risks-and-success-checklist.md` | Present |
| 36 | `08-PAGE-CATALOG/` | Present; README plus 12 category tables |
| 37 | `07-IMPLEMENTATION/01-implementation-specification-acceptance-gates.md` | Present |

Grouping multiple numbered sections in one Markdown file is not inherently incorrect. The important requirement is that every source section remains identifiable, complete, cross-linked, and consistent. The Master Index initially placed supporting Section 37.2/37.3 registers before Section 36. This was corrected on 2026-12-11: the Page Catalog (Section 36) now precedes the Implementation section and its supporting 37.x registers.

## 3. Initial findings

### 3.1 Confirmed structural matches

- All source section numbers 1–37 have a corresponding location in the current documentation structure.
- The main product modules are represented in the module documentation.
- Section 16 has a dedicated PostgreSQL design document.
- Section 37 has a dedicated implementation and acceptance-gates document with subsections 37.0–37.21.
- Section 36 has a Page Catalog split into 12 Markdown files, with 483 entries recorded in its README.
- The repository records the source filename/internal-version discrepancy.

### 3.2 Confirmed issues requiring correction or explicit decision

| ID | Area | Finding | Required action |
|---|---|---|---|
| AUD-001 | Master Index | Initially listed supporting Section 37.2/37.3 registers before Section 36. | CORRECTED on 2026-12-11: moved 37.2/37.3 links under the Implementation section, after Page Catalog. |
| AUD-002 | Page Catalog | Many rows use `Not specified in source` for Access Level, Role/Permission and Security Requirements. This is honest source preservation, but it is not a complete authorization design. | Derive page access from the approved Section 29 permission model and Section 37.7 rules; do not guess. |
| AUD-003 | Security | Section 19 in the current GitHub file is a compact summary and does not, by itself, provide a complete operational security specification. | Reconcile it with Sections 16, 17, 18, 29 and 37.6, 37.7, 37.12, 37.15. |
| AUD-004 | Roles & Permissions | Current Section 29 summary captures layered roles and core principles, but the full permission catalogue, role-grant workflows, conflict rules and module-level access matrix need cross-checking against the source and Section 37.7. | Build one canonical authorization model and reference it from Page Catalog and module specifications. |
| AUD-005 | Technology consistency | Earlier discussion proposed additional technologies (for example, a separate OPA-based design) that are not automatically approved by the source. | Retain source-selected defaults unless an ADR proves a change is needed. |
| AUD-006 | Documentation navigation | The 37 source sections are grouped into fewer topic files. | Keep grouping only where it improves maintainability; preserve explicit numbered headings and a complete index. |
| AUD-007 | Page Catalog | Section 36 includes guest/public, account, module, staff, affiliate/support and admin page groups. | Verify every source Page ID, route, section assignment and any Section 37 additions against all 12 category files. |

## 4. Authorization baseline to preserve during redesign

The source establishes a layered model, not a single role selected during registration:

1. Base roles.
2. Capability roles.
3. Resource-scoped memberships.
4. Entitlements.
5. Staff roles.

Permission naming convention: `module:resource:action`.

The source also requires server-side permission and scope checks, resource ownership checks, least privilege, staff audit, MFA for sensitive staff/admin access, and centralized role application/approval workflows.

Section 37.7 adds explicit evaluation and conflict rules:
- Fail closed.
- Validate principal/account state, resource state, tenant/resource scope, active grant, requested permission, entitlement/limits and policy predicates.
- Any explicit deny, invalid scope, conflict or missing policy data wins over allow.
- Do not use “highest role wins”.
- Entitlement does not grant permission; permission does not bypass a limit or legal policy.
- Delegation must remain within the grantor's authority and scope.
- Sensitive financial/high-impact actions require separation of duties/maker-checker where specified.
- Revocation and role changes must invalidate or version-control cached grants.

The implementation must remain as simple as possible while satisfying these rules. Do not introduce a second or third policy engine without a documented need and ADR.

## 5. Required reconciliation sequence

| Order | Workstream | Exit condition |
|---:|---|---|
| 1 | Source-to-GitHub section audit | Each section 1–37 is marked MATCHED, PARTIAL, MISSING, CONFLICT or OPEN, with evidence and file paths. |
| 2 | Foundation and architecture | Product scope, principles, stack, architecture, monorepo and UI shell agree with the source. |
| 3 | Platform core and modules | Module roles, features, APIs, events, data ownership and permissions are consistent. |
| 4 | Data and engineering | Database, runtime, API, security, performance, testing and DevOps are cross-consistent. |
| 5 | Platform systems | Ports, lifecycle, ecosystem, revenue, economy, roles, navigation, branding, ads and additional systems agree. |
| 6 | Page Catalog | All source page IDs/routes are accounted for; access policies reference the canonical permission catalogue. |
| 7 | Implementation specification | Acceptance gates reflect the approved architecture and decisions. |
| 8 | Final verification | Links, references, duplicated rules, contradictions, missing IDs, and status labels are checked. |

## 6. Change-control and verification rules

- Work on branch `docs/reconcile-v4.2`; do not make unreviewed edits directly to `main`.
- Update one logical workstream at a time.
- Fetch the latest file and SHA before every update.
- After each write, fetch the file again and verify the saved content.
- Cross-file changes must be checked together before the workstream is marked complete.
- Keep an explicit change log with the source section, reason, affected files and verification result.
- Do not claim security is 100% guaranteed. Record concrete controls, tests, operational owners and residual risks.

## 7. Current completion status

This file records the initial structure and targeted-content findings only. It is **not** the final audit of every sentence, table row, route, permission, API or acceptance criterion. The next work must complete the detailed source comparison before broad edits are made.


## 8. Detailed audit — Sections 1–7

**Audit scope:** Source DOCX pages 1–12, Sections 1–7; compared with the six linked GitHub specification files. This is a document-consistency audit, not a runtime/security test.

| Section | GitHub location | Status | Findings / disposition |
|---|---|---|---|
| 1. Project Overview | `01-FOUNDATION/01-project-overview.md` | PARTIAL — source ambiguity retained | The English translation preserves the source's “eight modules” wording while listing nine names. This is an inconsistency in the source itself. Do not silently change the count; product owner must confirm whether “eight” excludes Tools or is simply an outdated count. |
| 2. Design Principles | `01-FOUNDATION/02-design-principles.md` | MATCHED | The nine principles and stated thresholds are represented. These are product targets, not proof that the implementation meets them. |
| 3. Technology Stack | `02-ARCHITECTURE/01-technology-stack-and-architecture.md` | MATCHED WITH VERIFICATION LIMIT | Stack, phase restrictions, GCP-first policy, and conditional additions are represented. Exact versions and the source's statement that versions were verified on 2026-12-09 have not been independently checked in this documentation audit. Launch-region/provider/legal/cost checks remain gates, not completed facts. |
| 4. High-Level Architecture | `02-ARCHITECTURE/01-technology-stack-and-architecture.md` | PARTIAL — corrected where unambiguous | The source architecture diagram omitted Blog even though Blog is a defined module in Section 1 and Section 15. The GitHub diagram now includes Blog. Messenger is listed in Section 1 but not in the Section 5 domain-module list; Sections 6–7 show messaging/inbox capabilities. Its bounded-context ownership remains OPEN rather than being guessed. |
| 5. Monorepo Structure | `02-ARCHITECTURE/02-monorepo-structure.md` | MATCHED | Workspace, app/package boundaries, module ownership, generator, CI boundaries, and staged service extraction are represented. |
| 6. UI Shell | `03-PLATFORM-EXPERIENCE/01-ui-shell.md` | MATCHED AFTER ALIGNMENT | The source Section 6 uses the generic label `packages/ui`, while Section 5 defines `packages/ui-core` and `packages/ui-web`. GitHub now follows the more specific Section 5 package boundary and records the alignment. |
| 7. Platform Core | `03-PLATFORM-EXPERIENCE/02-platform-core.md` | PARTIAL — phase conflict resolved conservatively | The source lists Python AI moderation in Platform Core but prohibits Python/ML in Phase 0/1. GitHub now makes the baseline moderation workflow non-ML and gates AI moderation to a later approved phase with privacy/bias review, evaluation, acceptance tests and ADR. Video transcoding is likewise gated on an approved video feature. |

### 8.1 Source-level issues that must remain visible

1. **Module count:** “eight modules” vs. nine listed names. This requires product-owner confirmation; no count was silently altered.
2. **Messenger ownership:** Messenger is named as a platform module in the overview but is absent as a separate domain module in the monorepo list. Current documentation treats it as an unresolved boundary, not a new service/module decision.
3. **AI moderation phase:** The source's Platform Core mentions Python-based AI detection while the Phase 0/1 rules forbid Python/ML. The safe, low-complexity interpretation is non-ML moderation first; AI is conditional/later and requires explicit approval.
4. **UI package naming:** Source Section 6's generic `packages/ui` label conflicts with the more precise `packages/ui-core` + `packages/ui-web` split in Section 5. GitHub is aligned to Section 5.
5. **Version verification:** The source states that certain exact software versions were verified on 2026-12-09. That statement is source content, not independent verification by this audit.

### 8.2 GitHub edits completed in this workstream

- Added Blog to the Section 4 architecture diagram because it is explicitly a defined module elsewhere in the source.
- Added an explicit OPEN architecture note for Messenger ownership; no separate Messenger service/module was invented.
- Replaced the generic UI component package label with the two package names already defined by Section 5.
- Clarified that the initial moderation workflow is non-ML and that AI moderation is a later gated option, resolving the Phase 0/1 Python conflict without adding a new runtime.
- Gated video transcoding on approval of the video feature, consistent with the conditional media-worker policy in the stack.

### 8.3 Verification

The three edited Markdown files were fetched again from `docs/reconcile-v4.2` after the commits. Their saved content must be rechecked against the latest branch state before this workstream is marked fully closed. No changes were made to `main`.

### 8.4 Exit status

Sections 1–7 are **not fully closed** because the module-count and Messenger ownership decisions need product-owner confirmation, and exact software-version statements need independent verification. Other listed edits are documentation consistency corrections based on explicit source cross-references.


## 9. Detailed audit — Sections 8–15

**Audit scope:** Source DOCX pages 12–20, Sections 8–15; compared with the three GitHub module specification files. This review checks the documented feature scope and phase constraints; it does not validate implementation or legal permissibility.

| Section | GitHub location | Status | Findings / disposition |
|---|---|---|---|
| 8. Social | `04-MODULES/01-social-quiz-forum.md` | MATCHED — document scope | Core/advanced features, Messenger capabilities, groups/pages/events, later live/call/E2EE, creator tools and safety conditions are represented. Messenger's ownership boundary remains OPEN as recorded under Section 4/5. |
| 9. Quiz | `04-MODULES/01-social-quiz-forum.md` | PARTIAL — policy decision open | Core and advanced quiz features are represented. The source includes “Prize/Entry Fee Quiz (Wallet)”; its legal, consumer-protection, age/market and non-gambling product model is not established by the documentation. Do not implement paid-entry/prize mechanics until a documented legal/product approval confirms the exact model and eligibility. |
| 10. Forum | `04-MODULES/01-social-quiz-forum.md` | MATCHED — document scope | Categories, threads/replies, moderation, reputation, private communities, bounties and SEO features are represented. Permission details are to be centralized under Section 29 rather than duplicated here. |
| 11. E-Commerce | `04-MODULES/02-ecommerce-jobs.md` | PARTIAL → feature coverage expanded | The previous GitHub summary omitted source capabilities including shipping/courier integration candidates, delivery/tax calculation, flash sales, bundles, pre-orders, loyalty/referrals, recommendations, verified reviews, seller analytics, fraud detection, multi-currency/tax, live commerce and social sharing. These are now recorded as advanced capabilities/options, not selected vendors or Phase 0 commitments. |
| 12. Jobs | `04-MODULES/02-ecommerce-jobs.md` | PARTIAL → feature coverage expanded | The previous summary omitted the application pipeline, calendar/video interview scheduling, job alerts, company reviews, salary insights, resume builder, employer branding, sponsored jobs, ATS export, fake-job detection and verified-company badge. These are now represented. AI matching remains later/opt-in and subject to privacy/consent, bias review, user correction, measurable benefit and ADR. |
| 13. Stock Media | `04-MODULES/03-stock-media-tools-blog.md` | PARTIAL → phase gates clarified | Asset types, marketplace, licensing, upload, secure delivery, contributor, legal/trust and growth capabilities are represented. Visual search (pgvector/OpenSearch), Python AI tagging and AI Generation Studio are now explicitly later/conditional; they are not Phase 0/1 dependencies. |
| 14. Tools | `04-MODULES/03-stock-media-tools-blog.md` | MATCHED — document scope | Plugin architecture, client-side preference, categories and common tool features are represented. Each tool still needs a separate safety/privacy and data-processing review before implementation where it handles sensitive inputs or external services. |
| 15. Blog | `04-MODULES/03-stock-media-tools-blog.md` | MATCHED — document scope, pending cross-system validation | Roles, editor/publishing, publications, newsletter/paywall, revenue models, reader-allocated membership pool, earnings integrity, partner program, moderation, discovery, integrations, API/events/permissions are represented. Finance, wallet, ads, privacy and role rules must still be reconciled with their canonical sections. |

### 9.1 Open decisions / constraints

1. **Paid-entry/prize quiz:** The source mentions it but does not define a legally approved, market-specific, non-gambling model. Keep the capability blocked from implementation until the product owner and qualified counsel approve a precise model. Do not assume that labeling a quiz “skill-based” makes every paid-entry prize model lawful.
2. **Advanced ML/AI:** The source contains optional AI/ML features across Social, Quiz, Jobs, Stock Media and Blog, while Phase 0/1 prohibits Python/ML infrastructure. Treat these as later, separately approved capabilities; do not scaffold a Python service in MVP.
3. **Provider examples:** Shipping aggregators and payment rails are candidates/examples only. No provider is selected until launch-market, merchant eligibility, payout, fees, settlement, refund and compliance checks are complete.
4. **Financial integrity:** Quiz prizes, job escrow, seller payout, contributor royalties, blog earnings and ads revenue must use the canonical wallet/ledger and approved financial workflows. A module-level “earning” or “points” field must not become an independent financial authority.
5. **Page/API/permission coverage:** The module feature summaries do not replace Page Catalog rows, API contracts, event schemas, authorization tests or acceptance gates. These are audited in later workstreams.

### 9.2 GitHub edits completed in this workstream

- Restored omitted advanced E-Commerce feature coverage while clearly marking integrations as candidates/options.
- Restored omitted Jobs pipeline, interview, candidate/employer and trust features.
- Added explicit phase/ADR/privacy gates for Stock Media visual search, AI tagging and AI Generation Studio.
- No payment processor, shipping provider, AI provider or new runtime was selected.

### 9.3 Verification and exit status

The edited module files must be fetched again from `docs/reconcile-v4.2` and checked for the expected content before this workstream is closed. Sections 8–15 are **not fully closed** until the paid-entry quiz policy decision and cross-system finance/security/role checks are resolved.


## 10. Detailed audit — Sections 16–23

**Audit scope:** Source DOCX pages 20–45, Sections 16–23; compared with the two GitHub data/engineering files. This is a documentation review, not a database benchmark, cloud availability check, penetration test or legal opinion.

| Section | GitHub location | Status | Findings / disposition |
|---|---|---|---|
| 16. PostgreSQL Database Design | `05-DATA-ENGINEERING/01-postgresql-database-design.md` + `03-canonical-table-catalog.md` | PARTIAL — logical catalog restored; migration specification remains open | Added a separate source-aligned table catalog covering the logical tables, fields and source-stated constraints in Sections 16.5–16.11, plus webhook/reconciliation records required by Section 37.2. The design file now links to it. This closes the missing logical catalog transcription gap, but it does not make the schema migration-ready: nullability/defaults, complete FK/UNIQUE/CHECK definitions, indexes, ownership, retention/data classes and query patterns still need per-table review and approval. Detailed query/index, partition/sharding, transaction/retry, connection-pool/security/backup/migration and phased-evolution guidance remains in the design file. |
| 17. Server and Runtime | `05-DATA-ENGINEERING/02-runtime-api-security-performance-devops.md` | MATCHED — evidence gates remain open | Production baseline, edge path, workload placement, autoscaling guardrails and regional/cost/load-test gates are represented. Region/quota, provider terms, RTT, cost and load capacity are not independently proven by the document. |
| 18. API Design | Same file, Section 18 | MATCHED — implementation detail remains in Section 37 | REST/OpenAPI, WebSocket/SSE, cursor pagination, error shape, versioning, shared validation, idempotency, rate limits, internal communication and caching are represented. Endpoint-by-endpoint contracts still belong in the implementation contract set. |
| 19. Security and Privacy | Same file, Section 19 | MATCHED TO SOURCE; operational depth cross-referenced | The current summary contains the source's OWASP, identity/secrets, workload identity, encryption, WAF/bot/CAPTCHA, upload, payment, privacy and scanning controls. The source itself gives a high-level control list, not a complete threat model or operational security runbook. Detailed authentication and authorization rules must be reconciled with Sections 29 and 37.6–37.7; database privacy/roles with Section 16.15. |
| 20. Performance and Reliability | Same file, Section 20 | MATCHED | Frontend/backend practices, conditional cache/queue, TBD application SLOs, backup/DR and restore-drill gates are represented. No capacity claim is approved until measured and signed. |
| 21. Testing and Code Quality | Same file, Section 21 | MATCHED | Test pyramid, proposed 80%/95% coverage gates, lint/type/scan gates and Definition of Done are represented. Coverage percentages remain proposed team gates as stated by the source, not proof of achieved quality. |
| 22. DevOps and Deployment | Same file, Section 22 | MATCHED | Environments, Terraform, GitHub Actions, Kubernetes rollout/rollback, managed GCP observability and prototype-vs-production distinction are represented. |
| 23. International Release and Localization | Same file, Section 23 | MATCHED — market decisions open | English-first, ICU/next-intl, language roadmap, content language, currency/tax/provider and legal-market matrix are represented. Actual country applicability, currency, tax and provider eligibility remain open pending qualified review. |

### 10.1 Source-level ambiguity / cross-section constraints

1. **Full table catalog:** Source Section 16 contains detailed table/column/constraint definitions beyond the current GitHub summary. These must be mapped table-by-table to avoid losing required data fields or invariants.
2. **Reading-event storage:** Source Section 16.2 says ClickHouse is deferred from Phase 0/1 until measured analytics volume requires it, but the schema catalog later mentions Blog reading events in ClickHouse without always repeating the phase gate. Preserve the Phase 0/1 prohibition; ClickHouse remains conditional/later only.
3. **Security completeness:** Section 19 is a control summary. It must not be represented as a complete security architecture. Authorization decision logic, authentication/session lifecycle, database access and release gates are defined in Sections 16, 29 and 37 and must be mutually consistent.
4. **Cloud deployment:** Delhi region, GKE/Cloud SQL versions, quotas, network path, price, latency and provider SLA/capacity must be independently verified before production approval. Documentation statements alone do not prove availability or suitability.
5. **SLO/RPO/RTO:** Source deliberately leaves application SLO/load and service-specific RPO/RTO values TBD. Do not insert arbitrary numeric targets.

### 10.2 GitHub edits completed in this workstream

- Restored detailed query/index design, representative index patterns, keyset pagination and projection guidance.
- Added a clear distinction between PostgreSQL partitioning and horizontal sharding, including routing-directory and safe shard-movement requirements.
- Restored transaction/retry/consistency rules, idempotency and transactional outbox boundaries.
- Restored connection-pool/PgBouncer compatibility checks, least-privilege DB roles, RLS caveat, privacy/legal-hold constraints, backup/PITR, migration and operational monitoring rules.
- Restored the phased database evolution sequence and production-like measurement requirements.
- No new database, cache, event bus, search engine, workflow engine or cloud provider was selected.

### 10.3 Verification and exit status

The updated database design file must be fetched again and checked for the inserted subsections. Section 16 remains **PARTIAL**: its source-aligned logical table catalog has now been added, but per-table migration-ready details and semantic field-by-field verification remain. Sections 17–23 are **document-matched** but retain production evidence gates and cross-reference validation. No changes were made to `main`.


## 11. Detailed audit — Sections 24–35

**Audit scope:** Source DOCX Sections 24–35 (Ports & Adapters, Module Lifecycle, Ecosystem, Revenue, Economy, Roles, Navigation, Branding, Ads, Additional Systems, Roadmap and Risks).

| Section | GitHub location | Status | Findings / disposition |
|---|---|---|---|
| 24. Ports & Adapters | `06-PLATFORM-SYSTEMS/01-ports-modules-ecosystem.md` | MATCHED | Used integrations only, contract tests, vendor-neutral domain IDs, PostgreSQL source of truth and conditional adapter selection are represented. |
| 25. Module Lifecycle | Same file, Section 25 | MATCHED | Manifest, module generator, schema ownership, feature-flagged release, disable/archive lifecycle, dependency boundaries, event compatibility and API deprecation are represented. Retention example remains illustrative. |
| 26. Ecosystem | Same file, Section 26 | MATCHED — product/legal gates remain | Shared account/profile/wallet/subscription/notifications/search/reputation/Creator Hub and cross-module flows are represented. Wallet Earnings includes Quiz Prize; that depends on the unresolved paid-entry quiz policy in Section 9. |
| 27. Revenue Model | `06-PLATFORM-SYSTEMS/02-revenue-wallet-economy.md` | MATCHED — assumptions only | Revenue streams, subscription tiers, example prices and percentages are represented as starting assumptions, not approved commercial terms. |
| 28. Economy System | Same file, Section 28 | MATCHED — launch gates open | Cash/Credits/Pending/Escrow/XP separation, Fee Engine, payout/KYC/tax, anti-abuse, finance reconciliation and immutable ledger authority are represented. Real-money features remain disabled until market/provider/Finance/Legal gates are signed. |
| 29. Roles & Permissions | `06-PLATFORM-SYSTEMS/03-roles-navigation-branding-ads-additional.md` | EXPANDED AND ALIGNED | The earlier GitHub summary lacked acquisition workflows, resource-scoped examples, sample permission matrix and implementation boundary. These are now included, including all five source layers, grant paths, fail-closed decision, in-process NestJS authorization module, open library ADR, scope tests, staff controls and Finance dual approval. Section 37.7 now explicitly references this canonical model. |
| 30. Dynamic Navigation | Same file, Section 30 | EXPANDED | Added L1/L2/L3 navigation layers, resolution formula, module switching lifecycle, role/entitlement/flag/region filtering, customization, deep links, keyboard/accessibility and contextual Create behavior. |
| 31. Branding & Color | Same file, Section 31 | EXPANDED | Added source module accent tokens, semantic colors, 60/30/10 and OKLCH guidance, contrast requirements, non-color cues, dynamic CSS token mapping, typography, icon, shape, motion and brand asset requirements. Actual component contrast still requires testing. |
| 32. Ads | Same file, Section 32 | EXPANDED | Added native delivery flow, module ad formats, placement configuration shape, default-OFF rule, prohibited placements, Admin/Advertiser controls, user privacy controls, targeting restrictions, invalid-traffic and billing safeguards. Example numeric placement values remain unapproved placeholders. |
| 33. Additional Systems | Same file, Section 33 | MATCHED — phase labels are planning guidance | Trust & Safety, Support, Unified Inbox, Reviews/Reputation, KYC, Admin/CMS, Growth, Developer Platform, Data/Experimentation, Privacy, IP/Legal, Search, Reliability/DR, FinOps and Mobile are represented. |
| 34. Roadmap | `06-PLATFORM-SYSTEMS/04-roadmap-risks-and-success-checklist.md` | MATCHED — estimates only | Phase order, approximate durations, deliverables, core team and release gates are represented as planning assumptions, not commitments. |
| 35. Risks & Checklist | Same file, Section 35 | CORRECTED | The source says “AI Filter from day one” in the risk table, which conflicts with its Phase 0/1 ban on Python/ML. GitHub now requires Report + Rate Limit for the first public release and gates AI filtering to a later approved feature with review, evaluation, measurable benefit and ADR. |

### 11.1 Security/authorization decisions now made consistent

- Keep one in-process NestJS authorization module for Phase 0/1; do not create a separate policy microservice.
- Keep the authorization-library choice OPEN until an ADR and proof of concept select it. No unverified policy engine is declared as selected.
- Use one canonical permission naming scheme: module:resource:action.
- Keep Base Role, Capability Role, Resource-scoped Membership, Entitlement and Staff Role distinct.
- Never treat a plan entitlement as permission or a navigation-hidden item as access control.
- Enforce resource/tenant scope and ownership server-side; fail closed on missing/conflicting data.
- Staff access is least-privilege, time-bound, audited and step-up protected; payout approval requires distinct Finance maker/checker principals.
- Section 36 must reference the canonical Section 29 permission catalogue; do not invent page-specific role names.

### 11.2 Remaining OPEN items

1. Authorization library selection and proof-of-concept result.
2. Final role/permission catalogue for every module and resource/action.
3. Paid-entry/prize quiz policy and any connected wallet/revenue flow.
4. Brand name/logo and final choice between Plus Jakarta Sans and Sora; Lucide vs. Phosphor icon library.
5. Actual WCAG contrast verification in rendered components.
6. Ads launch market, advertiser verification, permitted categories, targeting/consent, pricing, cadence, measurement and legal approvals.
7. Finance/provider/legal approval for all real-money, escrow, payout, tax and fee settings.
8. Confirm that the roadmap's Phase 0/1 scope is achievable with the available team and evidence; estimates are not guarantees.

### 11.3 Verification and exit status

The role/navigation/branding/ads file, Section 37 implementation file and roadmap file were fetched again after edits. The saved content was checked for the added role acquisition, fail-closed rule, Finance dual approval, navigation formula, brand tokens, ad controls, authorization cross-reference and AI phase gate. Sections 24–35 are **document-matched/expanded**, but the OPEN decisions above prevent treating the platform-wide systems as fully implementation-ready. No changes were made to `main`.


## 12. Detailed audit — Section 36 Page Catalog

**Audit scope:** Source DOCX Section 36.0–36.16 and the 12 GitHub Page Catalog category files, including Section 37.4 page additions TP467–TP483.

### 12.1 Page-row integrity

The 12 category files were fetched from `docs/reconcile-v4.2` and checked programmatically:

| Check | Result |
|---|---:|
| Total rows | 483 |
| Unique Page IDs | 483 |
| Duplicate IDs | 0 |
| Rows with malformed 12-column table structure | 0 |
| Rows with Access Level still marked “Not specified in source” | 0 |
| Rows with Required Role / Permission still marked “Not specified in source” | 0 |
| Standalone Freelancing rows | 0 |

The source has no separate Freelancing Page IDs. The temporary standalone file introduced during reconciliation has been removed; gig workflows remain represented in the Jobs catalog/source.

### 12.2 Access classification added

The previous Page Catalog left Access Level and Required Role / Permission blank-as-unknown for every row, even though Section 36.0 explicitly defines Guest, User, Role and Staff categories and Sections 36.6–36.14 split module pages into public, user, creator/provider and admin/moderator groups.

The 483 rows now have a classification derived from those source groups and aligned with Section 29:

- Guest/Public: published public information only; privacy/visibility filters still apply.
- Authentication: state-dependent pre-authentication or signed-in step-up flow.
- Onboarding: authenticated principal in onboarding state; no client-selected role.
- Authenticated User: active account, own-account/resource scope and server-side ownership checks.
- Wallet Owner: wallet/account ownership, action-specific permission and KYC/step-up/approval gates.
- Role-gated: named capability plus membership/ownership of the specific resource.
- Staff: explicit staff permission, assigned scope, MFA/step-up and audit.
- Organization/HRMS/LMS/Developer: scoped access classifications; unresolved role definitions are visibly marked OPEN.

Page Catalog security cells now contain shared baseline requirements derived from Sections 29, 36.0 and 37.6–37.7. This is not a substitute for endpoint-level authorization tests or page-specific legal/retention decisions.

### 12.3 Roles that remain OPEN

The source/added page rows reference actors not fully defined in the canonical Section 29 role catalogue:

1. HR / People Operations for HRMS employee records and workflows.
2. Instructor / Course Owner for LMS studio and course ownership.
3. Advertiser Account Member for Ads Manager and campaign scope.
4. Approved Affiliate account role/grant path.

These are now explicitly recorded in Section 29.7 as OPEN. They must be defined as scoped capability/resource-membership grants, with eligibility, grantor, scope, expiry/revocation and permission IDs, before the relevant pages are implemented. Do not create global Base Roles or silently give them access.

### 12.4 Permission-code limitation

The Page Catalog now identifies the access class and the required capability/resource boundary. It does **not** yet claim that all 483 pages have final permission IDs. The source does not provide a complete page-by-page permission catalogue, and Section 29 currently contains examples plus the evaluation model.

The remaining required work is to complete one canonical permission catalogue from the module action requirements and Sections 16, 18, 29 and 37.3/37.7, then map each protected API operation and Page ID to exact permission codes and scopes. A new traceability register records five source-defined permission IDs against semantically corresponding pages as PROPOSED only; those links require owner approval. All other action-level mappings remain OPEN.

### 12.5 Verification and exit status

All 12 Page Catalog category files were fetched again after updates. The audit confirmed 483 rows, 483 unique IDs, no malformed rows, no duplicate IDs, and no remaining “Not specified in source” values in the Access Level or Required Role / Permission columns. This verifies row structure and classification consistency, not that all final permission codes, route handlers or UI implementations exist.

Section 36 is **PARTIAL** until the canonical permission catalogue is complete, the OPEN role definitions are approved, every protected API operation is mapped and tested, and the derived page-family UI-state classifications in the traceability register are reviewed by domain owners and backed by acceptance evidence.


## 13. Detailed audit — Section 37 Implementation Specification

**Audit scope:** Source DOCX Sections 37.0–37.21 compared with `07-IMPLEMENTATION/01-implementation-specification-acceptance-gates.md`. All 22 numbered subsection headings (37.0 through 37.21) are present in GitHub. This is a heading/critical-rule audit; each contract, schema, acceptance test and numeric value still needs implementation-level verification.

| Subsection | Status | Critical finding / gate |
|---|---|---|
| 37.0 Scope/status | MATCHED | Scope and status convention present. |
| 37.1 Technology pins | PARTIAL — version timestamp corrected | Source claims Next.js 16.5.1 was verified on 09 Dec 2026. Current npm package metadata lists 16.5.1, but available release-history evidence places it after that date; the source's 09 Dec verification timestamp is therefore not established. The official Next.js support policy confirms 16.x Active LTS, not the exact patch's availability on 09 Dec. Cloud SQL PostgreSQL 18 support is documented by Google; active minor/instance edition must be checked against the target project. The GitHub docs now mark the Next.js pin/date NEEDS EVIDENCE rather than repeating the source claim as fact. |
| 37.2 Database ERD/migrations | PARTIAL — migration readiness OPEN | ERD, ownership, migration/seed order and webhook/reconciliation records are represented. Added a per-table readiness register and explicit DDL acceptance gate. The 152-row catalog is logical, not executable DDL; source-defined field and explicit-constraint transcription is reviewed, while migration-ready DDL, unspecified defaults/constraints/indexes, retention/query evidence and per-table approval remain OPEN. `growth.*` appears in the catalog but is omitted from the Section 37.2 owner list; ownership decision required. |
| 37.3 API/events/webhooks | PARTIAL — contracts not implemented | Added a source-bounded contract readiness register for the five endpoint examples, five event examples, response/error envelopes, idempotency, outbox/inbox and incoming/outgoing webhook rules. No complete route/event inventory or OpenAPI implementation is present. OpenAPI/JSON Schema versus shared Zod authoring direction remains OPEN. |
| 37.4 Page/UI-state coverage | SOURCE-PARITY REVIEWED — implementation contracts/tests open | A new register now covers all 483 Page IDs with derived page-family UI-state profiles and logical API-owner boundaries. Five source-defined permission IDs have proposed page associations, explicitly awaiting owner approval. Exact OpenAPI operation/schema links, full action permission/scope mapping, state-transition detail and E2E/visual/accessibility execution evidence remain OPEN. |
| 37.5 Bangladesh compliance | OPEN by design | This is explicitly a work checklist, not a legal conclusion. Money movement, payout, ads personalization, HR/LMS data and other material features remain blocked until qualified counsel and domain owners provide current evidence and written approval. |
| 37.6 Authentication/session/device | OPEN decision retained | Identity Platform is credential/MFA authority, but server-session-cookie vs client-token model, revocation behavior, device/session visibility and recovery policy require provider tests and a Security ADR. |
| 37.7 Permission/delegation | ALIGNED AFTER CORRECTION | Fail-closed evaluation, scope, explicit grants, entitlement separation, delegation limits, step-up, maker/checker and cache invalidation are present. Section 29 now defines the canonical five-layer model and in-process NestJS boundary. The authorization library and final permission catalogue remain OPEN. |
| 37.8 Wallet/refund/chargeback | MATCHED — financial gates open | Double-entry invariants, immutable posted entries, idempotency, compensating refunds, unknown provider timeouts, payout lifecycle and reconciliation are present. No real-money flow until provider/legal/Finance approval. |
| 37.9 Revenue attribution | MATCHED — parameters OPEN | Immutable source attribution, deterministic close, event dedupe, residual handling, review/appeal and linked adjustments are present. Weights, holds, windows and allocation rules remain OPEN; no values inferred from revenue examples. |
| 37.10 Organizations/HRMS | MATCHED — HRMS conditional | Organization tenancy, invitations, membership lifecycle and owner-transfer safeguards are present. HRMS is explicitly not MVP; HR role and sensitive-field access remain OPEN. |
| 37.11 LMS | MATCHED — conditional | LMS is not in the current core module list; enrollment, assessments, certificates and earnings require product/role/legal approval before scaffolding. |
| 37.12 QA/release | MATCHED | Permission/IDOR tests, ledger invariants, migration rehearsal, security scans, accessibility, failure/retry/idempotency and rollback are present. Coverage percentages remain proposed team policy. |
| 37.13 DR/RPO/RTO | OPEN | Service-specific targets and restore evidence require owner approval and drills; no invented values. |
| 37.14 Capacity/FinOps | OPEN | No approved RPS, concurrency, infrastructure size, budget or unit cost. Require representative load profile, quota/zone evidence, latency, cost and headroom. |
| 37.15 Security/incident response | MATCHED — operational evidence required | Data classification, threat model, secrets, least privilege, incident containment, evidence preservation, counsel-led notifications and tabletop exercise are present. Playbook owners/contact windows still need approval. |
| 37.16 Analytics | MATCHED — event registry required | Analytics is explicitly not the ledger and not a reason to add ClickHouse in MVP. PII exclusions, event schema, dedupe, data-quality and source reconciliation are present. |
| 37.17 Notifications | MATCHED — provider guarantees OPEN | In-app persistence/outbox and best-effort external delivery are distinguished; accepted is not delivered. Provider SLA/retry/retention settings remain OPEN. |
| 37.18 Search | MATCHED — conditional engine | PostgreSQL FTS v1, visibility filters, rebuild/shadow/switch/rollback and OpenSearch evidence gate are present. |
| 37.19 Ads | MATCHED — paid/personalized ads blocked pending gates | House Ads/Boost only in initial phase; full auction later; no paid/personalized delivery until legal/privacy/Finance approval. |
| 37.20 Moderation/appeals | MATCHED — policy parameters OPEN | Report lifecycle, explicit action states, human review for high-impact enforcement, independent appeal, evidence access and tests are present. |
| 37.21 Open Decision Register | MATCHED | Owners/evidence/approval register covers market law, providers, identity session, optional technology, HRMS/LMS/Ads, attribution, ads, notifications and moderation. |

### 13.1 Version evidence checked during this audit

- The npm package page currently lists Next.js 16.5.1: https://www.npmjs.com/package/next
- Next.js official support policy lists 16.x as Active LTS: https://nextjs.org/support-policy
- Google Cloud SQL version documentation supports PostgreSQL 18: https://cloud.google.com/sql/docs/postgres/db-versions
- Google Cloud SQL release notes report the PostgreSQL 18.6 maintenance rollout: https://cloud.google.com/sql/docs/postgres/release-notes

The npm package's current version does not, by itself, establish the exact historical publish timestamp or prove that the version was available on the source's stated 09 Dec check date. Confirm npm publish metadata and repository lockfile provenance before closing this finding. The Cloud SQL version list is provider-managed; record the target instance's active minor/edition at provisioning.

### 13.2 Exit status

Section 37 is **PARTIAL**: all numbered subsections exist and the critical cross-system rules are represented. The Section 16 logical table catalog has since been added, but per-table migration-ready details and semantic verification remain. The final Section 29 permission catalogue, exact endpoint contracts, provider tests, legal approvals, numeric SLO/RPO/RTO/capacity decisions and implementation evidence also remain outstanding.


### 10.4 Section 16 catalog reconciliation update — 2026-12-11

- Added `05-DATA-ENGINEERING/03-canonical-table-catalog.md`, sourced from Documentation v4.0 Sections 16.5–16.11 and the additional webhook/reconciliation records required by Section 37.2.
- Added Section 16.14 in `01-postgresql-database-design.md` linking the catalog.
- Re-read the created GitHub file from branch `docs/reconcile-v4.2`; confirmed the saved content is 218 lines and 32,764 characters. This verifies persistence and basic structure, not semantic equivalence of every field or migration correctness.
- Section 16 remains **PARTIAL**. Next verification must compare the catalog table-by-table with the source, resolve source ambiguities, and complete migration-ready details from Section 37.2 before any schema migration is approved.

- Automated name-level comparison against source PDF pages 26–34 detected 149 distinct `schema.table` definitions in Sections 16.5–16.11; all 149 are present in the catalog. The catalog contains 152 unique table rows total because it also includes the three additional records required by Section 37.2 (`platform.webhook_inbox`, `wallet.reconciliation_runs`, `wallet.reconciliation_items`). No duplicate catalog table names were detected. This check verifies table-name coverage only; it does not prove every field, constraint or type is semantically identical.

- Field/constraint spot-check across source pages 26–34 found a transcription omission: `identity.auth_identities.user_id` was missing the source `FK` marker. Corrected it to `user_id UUID FK`. The source also explicitly says `platform.notifications.id` is globally generated UUIDv7; this note is now preserved alongside the partitioned-PK uniqueness limitation. Re-fetched the catalog and verified both corrections are present. This is a targeted correction, not a claim that every field has passed independent exhaustive review.


### 10.5 Section 29 permission-catalogue reconciliation update — 2026-12-11

- Re-read Documentation v4.0 Section 29.1–29.4 and compared it with `03-roles-navigation-branding-ads-additional.md`.
- Confirmed the five-layer role model, role-acquisition workflows, five source permission-ID examples, fail-closed evaluation, in-process NestJS Phase 0/1 boundary, ADR-based library choice, illustrative matrix and privileged-staff safeguards are represented.
- Added `06-PLATFORM-SYSTEMS/05-canonical-permission-catalogue.md` as a source-bounded draft. It marks only the five explicitly named IDs as `SOURCE_EXAMPLE`; actions in the matrix without an ID remain `NOT DEFINED`.
- Linked the draft from Section 29.8. The catalogue remains **PARTIAL** until all API routes/use cases are inventoried and their permission IDs, resource scopes, ownership, entitlement/policy checks, audit events and tests are approved.
- Section 29.7 remains open for HR/People Operations, Instructor/Course Owner, Advertiser Account Member and Affiliate; no global Base Roles were invented for them.


### 10.6 Section 37.4 Jobs gig-marketplace classification correction — 2026-12-11

- The earlier reconciliation incorrectly introduced a standalone Freelancing module, navigation tab and page-catalog file. This was not part of the source structure and is withdrawn.
- Documentation v4.0 groups Gigs under Jobs & Gigs. The existing source Page IDs TP293JOB08 (Gigs Home), TP294JOB09 (Gig Detail), TP295JOB10 (Talent Profile) and TP307JOB22 (Gig Orders) remain in the Jobs catalog and are the canonical page entries.
- Buyer describes the authenticated customer side of a gig order/contract; it is not a separate global role. Freelancer is the service-provider capability role described by Section 29.2, not a separate module.
- Seller-side gig management is represented by TP321JOB36 (Gig Studio); staff moderation and dispute handling remain TP331JOB46 and TP332JOB47.
- Deleted the user-directed, non-source page family TP484FRE01–TP496FRE13 rather than preserving speculative duplicate pages. The Page Catalog returns to 483 rows across 12 category files; original source Page IDs remain unchanged.
- Updated the Jobs module description, UI Shell navigation and Jobs Page Catalog notes to keep all gig workflows under Jobs. No separate Freelancing module, manifest, navigation item, schema or service is approved.
- Buyer/seller action permissions, exact API contracts and contract/milestone transition rules remain OPEN for the Section 37.4 mapping. Financial movement remains subject to provider/legal/KYC/Finance gates.


### 13.3 Section 37.4 status correction — 2026-12-11

A follow-up source check found that the earlier Section 37.4 status was overstated. Documentation v4.0 explicitly defines a common UI-state set (including loading, empty/no-results, stale/refreshing, validation, queued/processing, success/receipt, retryable/terminal errors, offline/partial failure, session/step-up, authorization, conflict, rate-limit, unavailable, locked/suspended, expired/cancelled/refunded and quarantined-upload states) and page-family acceptance requirements for authentication, feed/search, money, media/UGC and admin/moderation. It also requires shared state components and E2E/visual/accessibility tests mapped by page family.

The current Page Catalog still marks many per-row state cells as Not specified in source, and there is no complete Page-ID-to-API-dependency/permission/scope/state/test register. Therefore Section 37.4 is **PARTIAL**, not MATCHED. Do not close it until the source-defined state requirements are mapped to all applicable Page IDs, each protected operation has an approved API/permission/scope contract, and automated acceptance coverage is recorded. This is a documentation readiness gate, not evidence that UI or APIs have been implemented.


### 13.4 Page-to-API/Permission/UI-State register — 2026-12-11

Created `08-PAGE-CATALOG/13-page-api-permission-ui-state-register.md` with one traceability row for each of the 483 current Page IDs (483 unique IDs), a derived page-family acceptance profile and logical API-owner boundary for each Page Catalog family. Added `08-PAGE-CATALOG/14-page-api-capability-map.md` with one row per Page ID, linking its source feature/action description to the logical API capability and owner. The register distinguishes source-defined access/security data from derived classifications and OPEN contract/test evidence. It does not invent endpoint paths, HTTP methods, schemas or permission IDs. Five source-defined permission IDs are linked to semantically corresponding pages as PROPOSED associations pending owner approval. Exact OpenAPI operation/schema links, full action-level permission/scope mapping and executed E2E/visual/accessibility evidence remain OPEN. UI state profiles are requirements, not evidence of implemented UI or executed tests. HRMS/LMS/Developer Platform and money-related approval gates remain in force.


### 12.6 Route/surface integrity scan

A structural scan of all 483 Page Catalog rows found two genuine duplicate URL groups requiring product/UX decisions: `/g/[slug]` is assigned to TP092SOC19 (Group Page) and TP077SOC04 (Public Group); `/p/[id]` is assigned to TP075SOC02 (Public Post) and TP085SOC12 (Post Detail). These duplicate assignments were confirmed in the original DOCX and are recorded as SOURCE AMBIGUITY / NEEDS DECISION in the Page-to-API/Permission/UI-State Traceability Register; they were not introduced by the GitHub reconciliation. No route was silently renamed. Other repeated Route-cell values such as `Modal` and `Within a thread` are embedded/modal surfaces rather than navigable URL paths. Two rows list multiple intended paths in a single cell and need formatting normalization without dropping either path. Route-level acceptance remains OPEN until Product/UX confirms whether the two source-level duplicate paths are intentional route variants or require distinct paths. The Jobs source routes `/gigs` and `/talent/[username]` are retained; legacy redirect/alias policy is not specified and remains OPEN.


### 13.5 Working-branch verification snapshot — 2026-12-11

- Page Catalog: 12 category files; 483 rows; 483 unique Page IDs; no duplicate IDs; numeric TP001–TP483 sequence has no gaps. This verifies the current catalog's internal ID sequence, not a fresh semantic comparison of every row against the DOCX.
- Page/API/Permission/UI-State Traceability Register: 483 rows; 483 unique IDs; nine data columns per row.
- Page-to-API Capability Map: 483 rows; 483 unique IDs; its Page ID set matches the traceability register. Capability descriptions are source-feature excerpts (up to 500 characters); they are not endpoint contracts.
- Master Index: 37 relative links checked; all targets resolve on the working branch.
- Freelancing standalone page file is absent; no Freelancing navigation tab remains. Gig routes and pages remain in Jobs; Buyer is the order-side customer context and Freelancer is a Jobs capability.
- Two genuine Page Catalog route collisions remain OPEN: `/g/[slug]` and `/p/[id]`. Jobs legacy redirect/alias policy also remains OPEN.
- Branch comparison: `docs/reconcile-v4.2` is 108 commits ahead of `main`, 0 behind; 32 files differ (freshly verified on 2026-12-11). No merge or pull request has been created.
- This is documentation and structural verification only. It does not claim that APIs, UI, automated tests, migrations, security controls or production operations have been implemented or executed.


## 14. Consolidated documentation-readiness register — 2026-12-11

Created `DOCUMENTATION-READINESS.md` as the consolidated A–Z closure register. It separates documented requirements, structural verification, owner decisions, external evidence, implementation evidence and blocked capabilities. It consolidates the open product/architecture decisions, database/API/authorization/UI traceability work, legal/financial/provider gates and production operations evidence already identified in Sections 1–13.

The register does not invent approvals or silently close unresolved source ambiguities. It defines the order and evidence required to close each area and states the current conclusion: the documentation baseline is substantial and structurally checked, but the complete ecosystem is not yet implementation-ready. Phase-specific work may proceed only where its requirements and gates are closed; paid-entry/prize mechanics, real-money movement, paid/personalized ads and other gated capabilities remain blocked pending qualified review and explicit approval.

### 14.1 Current documentation status

- Source sections 1–37 have corresponding documentation locations.
- The Page Catalog has 483 unique Page IDs across 12 category files; the traceability and capability registers each cover the same 483 IDs.
- The logical table catalog contains all 149 source table names plus three Section 37.2 supporting records; source field/constraint transcription is reviewed, while migration-ready DDL and approvals remain open.
- The permission catalogue retains five source-defined examples; it is not a complete approved action-level catalogue.
- Source ambiguities and unresolved route collisions remain visible; no routes or module boundaries were silently renamed.
- Documentation status is not implementation, test, legal, security or production evidence.

### 14.2 Verification required after this update

Re-fetch `START_HERE.md`, `MASTER_INDEX.md`, `DOCUMENTATION-READINESS.md` and this report from the working branch. Verify all new relative links, preserve the existing page/table counts, and confirm that no source-level OPEN item was accidentally represented as approved. The documentation branch remains separate from `main`.


## 15. Domain-boundary and schema-ownership reconciliation — 2026-12-11

Created `02-ARCHITECTURE/03-domain-boundaries-and-ownership.md` after checking the original DOCX sections 1, 4–5, 16.4, 16.6 and 37.2.

### 15.1 Module-count and Messenger finding

- Section 1 contains a genuine wording inconsistency: it says “eight modules” while listing nine names including Messenger.
- Sections 4–5 enumerate eight product-domain folders/modules: Social, Quiz, Forum, Commerce, Jobs, Stock Media, Blog and Tools; they do not define a separate Messenger module folder.
- Sections 16.4 and 16.6 place conversations/messages in the Social schema, and Section 37.2 explicitly assigns chat to Social ownership.
- The new architecture note therefore proposes **eight product modules, with Messenger as a first-class Social capability**. This is a source-aligned reconciliation proposal, not an approved product-owner decision. DEC-001 and DEC-002 remain OPEN until approved.

### 15.2 Growth schema ownership finding

- The source table catalog defines `growth.referral_codes`, `growth.referrals`, `growth.affiliate_accounts` and `growth.affiliate_commissions`.
- The Section 37.2 module-ownership paragraph does not name Growth as a schema owner.
- The new note proposes a Growth capability as owner of referral/affiliate attribution records, with Wallet/Finance as the sole monetary ledger authority. DEC-006 remains OPEN pending Product, Finance and Engineering approval.

### 15.3 Verification and limits

The new domain-boundary file was fetched again from the working branch; its Messenger and Growth ownership sections were present. The Master Index and Documentation Readiness register link to the new proposal. This is a source-reconciliation improvement only: it does not approve a separate runtime, create an implementation, settle provider/legal requirements or authorize migrations. No source-level ambiguity was silently marked CLOSED.


## 16. Table-level database specification reconciliation — 2026-12-11

Created `05-DATA-ENGINEERING/06-table-level-schema-specification-register.md` after reviewing the source DOCX Sections 16.3–16.15 and 37.2, and the current PostgreSQL design, canonical table catalog and migration-readiness register.

### 16.1 Inventory and scope

- Parsed the current canonical table catalog and verified **152 unique schema-qualified table rows**: the 149 logical names attributed to Sections 16.5–16.11 plus `platform.webhook_inbox`, `wallet.reconciliation_runs` and `wallet.reconciliation_items` from Section 37.2.
- The new register tracks all 152 rows individually by schema and records the source-defined owner boundary or an explicit ownership decision requirement.
- Each table is marked OPEN for migration specification. This does not mean the source catalog has no useful field data; it means the per-table DDL, governance, query, lifecycle and approval evidence is not complete enough to claim migration readiness.

### 16.2 Preserved source rules

The register carries forward the source's UUID/TIMESTAMPTZ and money-type rules, same-schema/same-shard FK boundary, owner-controlled migrations, query-driven indexes/partitioning, expand/backfill/validate/switch/contract sequence, Prisma Migrate-only path, append-only financial/audit history, and no raw credential/card data in PostgreSQL. Missing defaults, relationships, retention periods, index definitions, shard counts and SLO values are not invented.

### 16.3 Open items

- TECH-001 remains OPEN: every table still needs a complete and reviewed migration record.
- TECH-002 remains PARTIAL: table-name coverage is checked, but exhaustive field/constraint parity against the source has not been completed.
- DEC-006 remains OPEN: Growth ownership still requires Product + Finance + Engineering approval.
- Wallet money movement and Ads remain subject to their existing Finance/legal/provider/privacy/product gates.
- No DDL, database migration, production approval or implementation was created.

### 16.4 Cross-document updates

The Master Index now links the new register. The Documentation Readiness register now distinguishes the completed table-level tracking document from the still-open DDL and semantic-parity work. The four changed files were re-fetched from the working branch. The new register contains 152 rows and 152 unique schema-qualified names; the Master Index link, TECH-001/TECH-002 updates, audit section, Growth ownership warning and table-review template were verified. Branch comparison is recorded below.


### 16.5 Post-write verification snapshot — 2026-12-11

- Re-fetched the new table-level register, Master Index, Documentation Readiness register and this reconciliation report from `docs/reconcile-v4.2`.
- Verified 152 table rows and 152 unique schema-qualified names in the new register.
- Verified the Master Index link resolves in the saved Markdown; readiness entries TECH-001 and TECH-002 point to the new work and retain OPEN/PARTIAL status; audit section 16 is present.
- Verified the register retains the unresolved Growth owner decision and includes the complete per-table review template.
- Latest branch comparison against `main`: **122 commits ahead, 0 behind**. No merge or pull request was created. (The comparison response returned 34 changed files.)
- This confirms saved documentation and structural checks only. It does not confirm exhaustive field parity, approved DDL, executed migrations, or implementation readiness.


## 17. API, event and webhook contract specification expansion — 2026-12-11

Expanded `05-DATA-ENGINEERING/05-api-event-webhook-contract-register.md` against the source DOCX Sections 18, 19 and 37.3.

### 17.1 Added contract material

- Operation-level specification requirements and lifecycle controls.
- Completion matrix for all five source endpoint examples.
- Stable error-code governance and status-family behavior.
- Event specification requirements and source example payload prompts for the five source event examples.
- Delivery/failure-state matrix covering outbox atomicity, duplicate delivery, transient failure, poison events, out-of-order callbacks and schema evolution.
- Generic incoming provider webhook sequence and provider-specific approval checklist.
- Realtime WebSocket/SSE, cache isolation and transport boundaries.
- Contract test matrix for schema, authn/authz, state, idempotency, pagination, resilience, events, webhooks, privacy and observability.
- Explicit closure status distinguishing documented rules from unapproved schemas and unimplemented runtime behavior.

### 17.2 Source limits preserved

The source contains five endpoint examples and five event examples, not a complete route/event inventory. The 483 Page IDs and capability map are not treated as concrete API routes. No endpoint names, permission IDs, provider algorithms, retry counts, payload schemas, cache durations or SLO values have been fabricated. The sample event data fields are explicitly marked as prompts, not approved schemas.

### 17.3 Readiness and verification

TECH-003, TECH-004 and TECH-005 were updated to reflect partial documentation and remaining owner/implementation evidence. The existing Master Index already links the API/Event/Webhook Contract Register. This documentation update does not create OpenAPI files, generated clients, runtime handlers, event consumers, provider adapters or test execution evidence.


## 18. Authorization and access-control specification — 2026-12-11

Created `06-PLATFORM-SYSTEMS/06-authorization-access-control-specification.md` from source Sections 7, 19, 29, 36, 37.6, 37.7 and 37.12.

### 18.1 Documented

- Five separate access layers: Base Role, Capability Role, Resource-scoped Membership, Entitlement and Staff Role.
- Source-defined role acquisition paths and controls.
- The five permission identifiers explicitly named by the source, preserving the `shop` module segment.
- Ordered fail-closed authorization evaluation, tenant/resource scope and ownership checks.
- Delegation limits, temporary elevation, break-glass, impersonation and maker/checker separation.
- Unresolved HR/People Operations, Instructor/Course Owner, Advertiser Account Member, Affiliate and other grant paths.
- Authorization cache/revocation requirements without assuming Redis or a TTL.
- Identity Platform mapping, session/device boundary and recovery flow.
- Required audit events, security tests and implementation acceptance gate.

### 18.2 Open items preserved

The full permission ID catalogue cannot be completed from five source examples alone. Exact per-operation permissions must be derived from approved API operations and resource ownership. HR/LMS/Ads/Affiliate grant paths require owner decisions. The authorization library and identity session/revocation model require ADR/provider evidence. No authorization code or test execution is claimed.

### 18.3 Cross-document updates

The Master Index links the new specification. DEC-005 and TECH-009 in Documentation Readiness now reference it while retaining OPEN/PARTIAL status. This remains a documentation-only update.


## 19. UI state and acceptance-test specification — 2026-12-11

Created `07-IMPLEMENTATION/02-ui-state-and-acceptance-test-specification.md` from source Sections 6, 36, 37.4 and 37.12.

### 19.1 Added

- Shared UI state catalogue including stale/refreshing, queued/processing, step-up, offline/partial failure, conflict, rate-limit, unavailable, locked/suspended and quarantined upload.
- Page-family matrix for Authentication, Profile, Feed/Social, Messenger, Quiz, Forum, Commerce, Jobs, Stock Media, Blog, Tools, Wallet/Billing, Ads, Support/Trust & Safety, Admin, Organization/HRMS, LMS and Developer Platform.
- Source responsive breakpoints and shared design-system requirements.
- Keyboard, screen-reader, focus, touch-target, contrast, reduced-motion and responsive acceptance.
- Page-level state record template and Given/When/Then acceptance format.
- Unit, integration, contract, E2E, visual, accessibility, security, performance and migration test layers.
- Definition of Ready/Done and page-state closure workflow.

### 19.2 Limits preserved

The family matrix is a baseline, not proof that every Page ID has been assigned or tested. HRMS/LMS/Developer Platform remain conditional. Numeric coverage percentages remain proposed policy until Engineering approval. Rendered accessibility, E2E, visual, load and migration tests require implementation and execution evidence.

### 19.3 Cross-document updates

The Master Index links the new specification. TECH-006 and TECH-007 in Documentation Readiness now identify the documented family-level baseline and remaining page-by-page/test evidence. No implementation or test execution is claimed.


## 20. Wallet, Finance and revenue-control specification — 2026-12-11

Created `05-DATA-ENGINEERING/07-wallet-finance-and-revenue-controls.md` from source Sections 15, 27–28, 32, 37.8–37.9 and 37.21.

### 20.1 Added

- Monetary value-type separation: Cash, Credits, Pending/Clearing, Escrow and XP/Points.
- Double-entry ledger invariants, atomic posting transaction and Wallet-only posting authority.
- Minor-unit money, basis-point fee and NUMERIC FX representation.
- Refund, chargeback/dispute, payout and reconciliation lifecycles.
- Deterministic revenue attribution/period close, immutable source references, rule versioning and adjustment/appeal controls.
- Billing, entitlement, promotional credit and reward-budget controls.
- Anti-abuse/fraud review and no silent/automatic clawback.
- Finance test suite, financial metric definitions and market/provider/legal release gates.

### 20.2 Open items preserved

Allocation weights, attribution windows, hold/release durations, fee/tax values, payout thresholds/cadence, provider/rail/currency, accounting policy, reconciliation SLA and metric formulas remain OPEN. Real-money movement remains BLOCKED pending Finance, qualified Legal/Compliance, provider, KYC/AML/tax, privacy/security and operational evidence. No legal approval or provider eligibility is claimed.

### 20.3 Cross-document updates

The Master Index links the new Finance control specification. GATE-002 and GATE-003 in Documentation Readiness now distinguish documented controls from policy and launch approval. This is documentation only; no ledger implementation, DDL or money movement is created.


## 21. Launch compliance and privacy evidence register — 2026-12-11

Created `06-PLATFORM-SYSTEMS/07-launch-compliance-and-privacy-evidence-register.md` from source Sections 19, 32, 37.5, 37.19–37.21.

### 21.1 Added

- Evidence requirements for jurisdiction, sub-product, official source/clause, effective/checked date, applicability, decision, owner, reviewer, approval, review trigger and customer-facing copy.
- Launch-market matrix for entity/marketplace, payments/stored value, KYC/KYB/AML/sanctions, tax/accounting, consumer/e-commerce, privacy, cookies, children, UGC/IP, ads, SMS/marketing, employment/HR, security/government requests, international transfers and AI/automated decisions.
- Feature kill-switch and launch-block rules.
- Privacy engineering, user-rights/data lifecycle, advertising controls, moderation/appeals, provider due diligence and incident/lawful-request readiness.
- Evidence record template and release acceptance gate.

### 21.2 Limits preserved

This is not a legal opinion or compliance certification. No law applicability, license, registration, consent basis, tax rate, retention duration, statutory deadline or provider eligibility is asserted. Bangladesh-qualified counsel and accountable domain owners must attach current official evidence and written approval. Real-money movement, paid/prize quiz, personalized ads and conditional HR/LMS remain gated.

### 21.3 Cross-document updates

The Master Index links the register. GATE-001 and GATE-004 through GATE-007 now point to its evidence requirements while retaining their approval/blocking semantics. No provider selection or legal approval is claimed.


## 22. Production operations, DR and capacity specification — 2026-12-11

Created `07-IMPLEMENTATION/03-production-operations-dr-and-capacity-specification.md` from source Sections 17, 20–22 and 37.12–37.15.

### 22.1 Added

- GCP-first environment/deployment and CI/CD release sequence.
- Observability contract and minimum service signals.
- SLO/error-budget definition requirements.
- Capacity/load model and k6 evidence requirements.
- FinOps cost categories and ownership.
- Per-service DR register for Cloud SQL, GCS, Identity Platform, GKE/Terraform/Artifact Registry, optional outbox/Pub/Sub, Wallet/payments, projections and notifications.
- Backup/restore integrity, incident response, rollback/forward-fix and production-readiness checklist.
- Security operations baseline and explicit operational decision register.

### 22.2 Limits preserved

No application SLO, RPO/RTO, peak RPS, concurrency, active-user capacity, node/DB sizing, monthly budget, unit cost, provider quota, alert threshold or incident deadline is invented. All require measured evidence and named approval. No cross-region data copy is approved without residency review. This does not claim production deployment, load test, restore drill or incident tabletop.

### 22.3 Cross-document updates

The Master Index links the new operational specification. The Documentation Readiness operations section now points to the documented requirements while retaining all actual numeric values and evidence as OPEN.


## 23. Organization, HRMS and LMS conditional workflow specification — 2026-12-11

Created `04-MODULES/04-organization-hrms-lms-conditional-workflows.md` from source Sections 29, 33, 36, 37.4 and 37.10–37.11.

### 23.1 Added

- Organization and membership lifecycle, single-use hashed invitations, scoped role preview, expiry/revocation audit and owner-transfer safeguards.
- Membership/team/offboarding versioned events and access/session/key revocation boundary.
- Organization workflow acceptance tests for replay, expiry, tenant isolation, ownership transfer and privilege escalation.
- HRMS conditional schema/data boundary, restricted sensitive fields, joiner/mover/leaver/leave workflows, self-view/correction, no self-approval and payroll exclusion.
- LMS conditional ownership, immutable course versions, enrollment/progress/assessment/certificate lifecycle, Quiz API reuse and Wallet-only financial settlement.
- Page ID mapping for TP469ORG01–TP479LMS06 and explicit deferred status until phase approval.
- Named owner decisions and release gates.

### 23.2 Limits preserved

Organization lifecycle requirements are source-defined; invitation expiry and grant hierarchy still need owner-approved values. HRMS and LMS remain conditional future scope, not MVP commitments. No new canonical runtime module, schema migration, HR/payroll capability, paid course flow or instructor payout is authorized.

### 23.3 Cross-document updates

The Master Index links the new conditional workflow document. DEC-010 in Documentation Readiness now records the completed conditional design documentation while retaining Product/Legal/Security approval as OPEN.


## 24. Trust & Safety, moderation and appeals specification — 2026-12-11

Created `04-MODULES/05-trust-safety-moderation-and-appeals.md` from source Sections 7, 19, 29, 32, 36, 37.5 and 37.19–37.21.

### 24.1 Added

- Report intake, triage, assignment, evidence review, action/no-action and closure lifecycle.
- Explicit moderation target/account states and immutable decision/audit requirements.
- Human-review boundary for high-impact/permanent enforcement, payout/fraud conclusions and legal takedown.
- Appeal lifecycle, reviewer conflict/independence and notification requirements.
- Least-privilege evidence access, reporter safety, anti-retaliation and retention/legal-hold boundary.
- Notice/takedown/counter-notice, repeat-infringer and creator-rights workflow requirements.
- Child-safety escalation controls and market-specific approval requirements.
- Cross-module enforcement ownership and test matrix.

### 24.2 Limits preserved

Policy reason-code taxonomy, appeal windows, queue priority, staffing, child-safety escalation, evidence retention, legal notice deadlines and automated classifier activation remain OPEN. No foreign-law compliance claim, legal deadline or deployed moderation capability is asserted.

### 24.3 Cross-document updates

The Master Index links the new Trust & Safety specification. The Documentation Readiness operations section references it while retaining policy/legal/implementation evidence as OPEN.


## 25. Source-copy completion and structural parity audit — 2026-12-11

A further comparison was performed using the uploaded Documentation v4.0.docx and the current documentation branch.

### 25.1 Verified source-derived content

- Canonical database catalog: **152 unique table entries**, no duplicate table names. Source-defined field lists and explicit constraints are transcribed; the three Section 37.2 supporting records are included.
- Page catalog traceability: **483 unique Page IDs** in the Page/API/Permission/UI-State register.
- Page-to-API capability map: **483 unique Page IDs**; its ID set exactly matches the traceability register (no missing or extra IDs).
- Source route conflicts remain recorded rather than silently renamed.
- The five source endpoint examples and five source event examples remain the only explicitly enumerated core examples in Section 37.3; the page capability map is not promoted to an invented endpoint inventory.

### 25.2 What copying the source can and cannot close

Copying source material closes transcription only where the source actually defines the information. The source does not provide a complete executable DDL specification for all tables, a full HTTP operation inventory with request/response schemas for every page, an approved action-level permission catalogue, final owner-approved page-state assignments, or executed test evidence. Those are not missing paragraphs that can safely be filled by copying; they require owner decisions, technical specification or implementation evidence.

### 25.3 Current truthful conclusion

The source-defined catalog and page-ID structures have been transcribed and structurally checked. The documentation set is organized and substantially complete as a source translation, but it is **not** a fully approved A–Z implementation specification. Open decisions and evidence gates remain explicit. No application code, executable database migration, provider integration, legal approval, production deployment or test execution is claimed.


## 26. Runtime/version and conditional-technology source parity — 2026-12-12

Rechecked source Sections 17 and 37.21 against `05-DATA-ENGINEERING/02-runtime-api-security-performance-devops.md`.

### 26.1 Transcribed and clarified

- Production runtime baseline: Next.js/NestJS + Fastify modular monolith, TypeScript-first, PostgreSQL on Cloud SQL, GCP-first deployment and managed observability.
- Dated source version decisions: Next.js 16.5.1 and Cloud SQL PostgreSQL major 18, both explicitly requiring release-time revalidation; no claim that these remain the latest versions.
- Prisma + Prisma Migrate remains the sole selected migration path; generated SQL review is required.
- Compatible patch versions for Prisma, React, NestJS, Node.js and pnpm must be verified and pinned during repository bootstrap; immutable container digests and a patch/rollback policy are required.
- Redis, Pub/Sub (outbox first), OpenSearch, ClickHouse, Temporal, pgvector, Go/Python services and separate worker pools remain conditional and require a measured need, owner, acceptance evidence and ADR.

### 26.2 Limits preserved

No package lockfile, container build, compatibility test, current security-advisory check, cloud-region/quota check, load test or production deployment was executed by this documentation update. Those remain implementation/release evidence, not documentation claims. The source's numeric coverage gates are retained as proposed project gates, not evidence of test coverage already achieved.
