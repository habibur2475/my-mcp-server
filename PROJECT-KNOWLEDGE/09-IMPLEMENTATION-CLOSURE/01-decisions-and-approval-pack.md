# Implementation Closure Pack — Decisions, Approvals and Evidence

**Status:** PROPOSED / PARTIAL. This file records recommended decisions and the evidence required to close them. Nothing here is an owner approval, legal opinion, Finance sign-off, provider approval, test result or production authorization.

## 1. Recommended product and ownership decisions

| ID | Recommended decision | Why this is the lowest-risk interpretation | Required approval / closure evidence | Current state |
|---|---|---|---|---|
| DEC-001 | Use eight product modules: Social, Quiz, Forum, Commerce, Jobs, Stock Media, Blog and Tools. Messenger is a capability within Social, not a ninth module. | Matches the source architecture/module folders and the stated “eight modules” count while preserving Messenger as a named capability. | Product owner approves the canonical list and source wording. | PROPOSED |
| DEC-002 | Social owns conversations, members and messages. Notifications, media and search remain shared platform capabilities. | Matches the source's shared-platform boundaries and avoids a duplicate Messenger data owner. | Product + Social owner approve the ownership map and API/event boundaries. | PROPOSED |
| DEC-003 | Keep /g/[slug] as the canonical group resource route. TP077SOC04 is its guest/public state; TP092SOC19 is its authenticated/member state. Preserve both Page IDs and test access-dependent rendering. | Both source rows describe the same group resource and same route; this is a page-state distinction, not a need for two conflicting route handlers. | Product + UX approve one route resolver, guest/member state rules and Page-ID traceability. | PROPOSED |
| DEC-004 | Keep /p/[id] as the canonical post resource route. TP075SOC02 is the guest/public state; TP085SOC12 is the authenticated detail state. Preserve both Page IDs. | Both source rows describe the same post resource and same route; access and available actions differ by authentication/ownership. | Product + UX approve state mapping, edit/delete ownership checks and route acceptance tests. | PROPOSED |
| DEC-005 | Do not invent legacy Jobs aliases. Inventory deployed/externally indexed legacy URLs first; then define explicit permanent redirects to the canonical Jobs routes. | The source asks for redirect policy but does not enumerate old URLs. A guessed wildcard could break valid routes or SEO. | Product + SEO/Engineering approve the inventory, redirect map and tests. | OWNER APPROVAL REQUIRED |
| DEC-006 | Use scoped role assignments, not global role flags, for conditional grants: HR/People Ops → approved organization/branch/department scope; Instructor → course/cohort scope; Advertiser member → advertiser-account scope; Affiliate → affiliate-account scope. Every grant needs a grantor permission, eligibility, start/expiry, immediate revocation and audit record. Keep HRMS/LMS/Advertiser features disabled until their separate gates pass. | Prevents a capability in one tenant/account from granting access to another; follows least privilege and source-defined scope-aware authorization. | Product + domain + Security approve exact scope types, grantor, eligibility, permission codes, expiry, revocation and audit mapping. | PROPOSED |
| DEC-007 | Growth owns referral/affiliate attribution records in growth.*; Wallet alone owns monetary settlement and ledger posting. Growth calls the Wallet contract and never writes Wallet tables. | Separates attribution/business rules from financial authority and resolves the source ownership omission without cross-schema writes. | Product + Finance + Engineering approve Growth ownership, reward qualification and settlement boundary. | PROPOSED |
| DEC-008 | Defer HRMS, LMS and Developer Platform beyond the initial core release. Do not create their tables, APIs, permissions or UI workflows until scope, audience, data class, legal basis and owner are approved. | These are conditional systems in the source, not prerequisites for the initial walking skeleton. | Product + Legal/Privacy + Security approve a phase/scope ADR before activation. | PROPOSED |
| DEC-009 | Keep brand name, logo, typography and icon library undecided. Do not encode a temporary brand into database/API contracts. | Brand is not a technical dependency for the core schema or contracts. | Product/brand owner approves a brand decision record and design tokens. | OPEN |

## 2. Recommended technical decisions

| ID | Recommended decision | Implementation rule | Approval / proof required | State |
|---|---|---|---|---|
| TECH-001 | Zod schemas are the shared source for request/response validation; generate OpenAPI 3.1 from those schemas; generate the TypeScript API client from OpenAPI. | One schema definition per operation. CI must fail on generated-client drift. The generator package/version must be pinned only after a small compatibility proof. | API/Architecture owner ADR and a reproducible generation + drift test. | PROPOSED |
| TECH-002 | Use the in-process NestJS Authorization Module for Phase 0/1; no external authorization library initially. | Fail closed; server derives actor/tenant from verified identity; check action + resource + scope on every request; navigation visibility is not authorization. | Engineering + Security approve the ADR and pass authorization/IDOR tests. | PROPOSED |
| TECH-003 | Two ordered SQL migrations cover all 152 canonical catalog tables. GitHub Actions applied both, verified exact table-name coverage, duplicate-application rejection and SQL invariants on PostgreSQL 16/17/18. | Complete owner, retention, query/index and cross-shard FK decisions; no speculative defaults or undeclared FKs. | Confirm actual Cloud SQL major version; per-table schema-owner + Platform/DB review; Security/Privacy and Finance review where applicable; staging rehearsal and recovery evidence. | SOURCE DDL + CI PASS; RELEASE APPROVAL OPEN |
| TECH-004 | Use the checked-in OpenAPI file as the first operation-contract baseline, not as a complete API inventory. | Derive operations from approved use cases and Page IDs; each operation must have owner, exact permission/scope, schema, errors, idempotency and tests. | Domain/API owners approve the operation inventory and exact permission mappings. | PARTIAL |
| TECH-005 | Use versioned CloudEvents-compatible envelopes, transactional outbox and consumer inbox deduplication. Keep Pub/Sub optional until an asynchronous use case and ADR require it. | At-least-once delivery; idempotent consumer; durable handling before acknowledgement; audited replay; no PII/secrets in event payloads. | Each event owner approves payload, PII class, ordering, replay, retention and compatibility policy. | PARTIAL |
| TECH-006 | Do not infer permission identifiers from page labels. Keep social:post:create as the only source-defined example in this pack. | Add an operation-to-permission row for every approved API, including owner/tenant/resource scope and entitlement boundary. | Security + Product + domain owners approve the complete mapping. | OPEN |
| TECH-009 | Continue using Google Cloud Identity Platform for authentication; keep application authorization in the API. Do not store provider refresh tokens or passwords in application tables. | Cookie/session transport, token assurance, session revocation visibility and step-up mechanism must be documented against current provider capabilities. | Security ADR, provider configuration evidence and session/revocation tests. | OPEN |
| TECH-010 | Pin exact compatible runtime/package versions at implementation start; verify security advisories and build reproducibility then. | Commit lockfile, container image digest and verification date. Do not treat a dated source pin as perpetual proof of safety. | Release owner signs the compatibility/build/security check. | OPEN |
| TECH-011 | Implement server-side fail-closed authorization and test cross-user, cross-tenant, scoped staff, delegation, revocation and privilege-escalation paths. | No client-provided owner/tenant/role is trusted. | Security review and linked automated test results. | OPEN |

## 3. Legal, privacy and provider approval pack

**No legal approval is represented here.** The launch-market context in the source is Bangladesh, but applicability must be assessed by Bangladesh-qualified counsel for the actual operating entity, data flows and product terms.

For every approval below, attach: jurisdiction; feature/data flow; current official source and clause; source publication/effective date; checked date; applicability reasoning; required UI/contract change; reviewer name and qualification; written decision; approval date; evidence link; next review trigger.

| Gate | Required written decision | Minimum evidence before activation | Current state |
|---|---|---|---|
| GATE-001 Paid-entry/prize Quiz | Whether the exact entry, reward, eligibility, age and sponsor mechanics are lawful in each target market. | Qualified market-specific legal review; approved rules/terms; eligibility and age policy; payment/reward flow; refund/dispute and complaint process. | BLOCKED |
| GATE-002 Wallet/deposits/payouts/escrow/refunds/chargebacks | Classification of stored value and each money flow; platform/merchant/agent roles; allowed rails and settlement model. | Finance-approved accounting model and chart of accounts; qualified legal/compliance opinion; current provider eligibility and signed terms; KYC/KYB/AML/sanctions/tax/privacy review; reconciliation, maker-checker, incident and customer-support controls; successful end-to-end tests. | BLOCKED |
| GATE-003 Creator/revenue sharing | Fee/commission rules, attribution, eligibility, holds/releases, reversals, refunds, disputes, tax and payout rules. | Versioned policy; worked examples for each revenue source; accounting/tax treatment; ledger/reconciliation tests; Product + Finance + qualified tax/legal approval. No source example percentage is an approved rate. | OPEN |
| GATE-004 Ads/advertiser services | Allowed categories, advertiser verification, targeting/consent, user controls, billing and invalid-traffic policy. | Privacy/legal review; advertiser/KYB process; consent and preference evidence; ad labeling and archive rules; billing/credit controls; tested OFF switch and audit. | BLOCKED — ads OFF |
| GATE-005 HRMS/LMS sensitive records | Purpose, lawful basis, exact fields, user roles, access, retention and deletion. | Approved scope and phase; data map; field-level access matrix; notices/consent where required; retention/legal-hold schedule; qualified legal/privacy/security review. | DEFERRED |
| GATE-006 External providers | Provider eligibility for the actual legal entity and launch country, supported currencies/rails, fees, settlement, SLA, security and data processing. | Current official provider documentation and signed contract; regional onboarding proof; data-processing/security review; webhook signature specification; failure/exit plan. | EXTERNAL EVIDENCE REQUIRED |
| GATE-007 AI/ML features | Permitted data use, profiling/automated decision boundaries, user notice and human review. | Privacy/bias assessment; explainability and appeal path; human-review policy; cost model; approved feature scope and ADR. | OPEN |

### Finance sign-off record — intentionally blank

- Legal entity / contracting entity:
- Market(s) and currency(ies):
- Finance approver (name/title):
- Qualified accounting/tax reviewer:
- Approved chart of accounts and account ownership:
- Revenue recognition and gross/net treatment:
- Approved fee/commission rule versions:
- Tax/invoice treatment by product:
- Refund, chargeback, reserve and dispute policy:
- KYC/KYB/AML/sanctions responsibility:
- Provider, settlement account and reconciliation source:
- Payout eligibility, maker-checker and limits:
- Reconciliation frequency, exception owner and SLA:
- Ledger test evidence and sign-off link:
- Decision: APPROVED / REJECTED / DEFERRED:
- Approval date:
- Review trigger:

### Legal / Privacy sign-off record — intentionally blank

- Jurisdiction and operating entity:
- Qualified counsel / privacy reviewer:
- Product and exact data flows reviewed:
- Applicable official sources and clauses:
- Terms, privacy notice, consent and cookie copy:
- Age/child-safety eligibility and safeguards:
- Marketplace, consumer, seller/creator and IP terms:
- Data map, processors, transfer/residency and retention:
- User access/correction/export/deletion and legal-hold process:
- Incident and lawful-request process:
- Decision: APPROVED / REJECTED / DEFERRED:
- Conditions and feature flags:
- Written opinion/evidence link:
- Approval date:
- Review trigger:

A blank record is not a sign-off. No one should fill the reviewer or approval fields on another person's behalf.

## 4. Production/test evidence record

For every executed test, store the test ID, exact commit SHA, environment, database/runtime version, command or test-run URL, start/end time, result, logs/artifact link, defect IDs, retest result and reviewer. A screenshot or proposed test case alone is not proof of execution.

**Current repository limitation:** the repository has documentation, SQL migrations, contracts and GitHub Actions CI using disposable PostgreSQL 16/17/18 containers. It still has no application runtime, package manifest, deployed application environment or persistent production-like staging database. Therefore API runtime, E2E, load, security, accessibility, staging migration/restore or legal/Finance approval tests cannot be marked PASS.

See [Acceptance and Evidence Matrix](./02-acceptance-and-evidence-matrix.md) for test IDs and the evidence template.
