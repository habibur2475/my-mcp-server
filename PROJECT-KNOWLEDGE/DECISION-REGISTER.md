# Product, Technical and Launch Decision Register

**Repository:** `habibur2475/my-mcp-server`  
**Source baseline:** Uploaded `Documentation v4.0 (1).pdf` (117 pages; internal title/version: `PROJECT_CONTEXT.md v4.2`)  
**Register date:** 2026-12-12  
**Approval state:** No item in this register is approved merely by being listed here.

## 1. Purpose

Recommended resolutions and the evidence/sign-off forms are maintained in [Implementation Closure Pack — Decisions and Approval Records](09-IMPLEMENTATION-CLOSURE/01-decisions-and-approval-pack.md). Those recommendations remain PROPOSED until the named owner records approval in this register.

This register consolidates decisions, technical completion items, and launch gates already identified by the source-reconciliation and readiness documents. It is an action tracker, not a replacement for the detailed specifications linked below.

Use these status labels consistently:

- `SOURCE-DEFINED` — directly specified by the source; not an owner approval.
- `PROPOSED` — a documented proposal awaiting approval.
- `OWNER-APPROVAL-REQUIRED` — an accountable owner must make and record the decision.
- `ENGINEERING-OPEN` — technical detail, contract, implementation, or evidence is incomplete.
- `EXTERNAL-EVIDENCE-REQUIRED` — current provider, legal, regulatory, market, or other external evidence is needed.
- `BLOCKED` — do not activate the affected capability until the named gate is satisfied.
- `NOT-IN-SOURCE` — the source does not define the value; do not invent it.

An item is closed only when its required evidence is linked and the decision owner/reviewer and date are recorded. Silence, documentation presence, or a proposed default does not count as approval.

## 2. Product and domain decisions

| ID | Status | Decision / unresolved point | Required owner(s) | Closure evidence |
|---|---|---|---|---|
| DEC-001 | OWNER-APPROVAL-REQUIRED | The source says “eight modules” but its Section 1 list names nine: Social, Messenger, Quiz, Forum, E-Commerce, Jobs, Stock Media, Blog and Tools. Confirm the canonical module count and wording; do not silently delete or add a module. | Product owner | Approved canonical module list and corrected source wording or an explicit recorded exception. |
| DEC-002 | PROPOSED | Proposal: Messenger is a Social capability, with Social owning conversations/messages and notification, media and search remaining shared platform capabilities. | Product owner; Social/domain owner | Written domain-ownership decision and updated ownership map. |
| DEC-003 | OWNER-APPROVAL-REQUIRED | Resolve the source route collision `/g/[slug]`: TP077SOC04 Public Group versus TP092SOC19 Group Page. Preserve both Page IDs. | Product; UX | Canonical route and page behavior decision, redirects/aliases if needed, and acceptance criteria. |
| DEC-004 | OWNER-APPROVAL-REQUIRED | Resolve the source route collision `/p/[id]`: TP075SOC02 Public Post versus TP085SOC12 Post Detail. Preserve both Page IDs. | Product; UX | Canonical route and page behavior decision, redirects/aliases if needed, and acceptance criteria. |
| DEC-005 | OWNER-APPROVAL-REQUIRED | Confirm Jobs legacy URL redirect/alias behavior. | Product; SEO/engineering owner | Approved legacy-route inventory, redirect rules and acceptance tests. |
| DEC-006 | OWNER-APPROVAL-REQUIRED | Define scoped grant paths for HR/People Operations, Instructor/Course Owner, Advertiser Account Member and Affiliate. | Product and relevant domain/security owners | For each capability: scope/membership model, grantor, eligibility, expiry, revocation, exact permissions and audit requirements. |
| DEC-007 | OWNER-APPROVAL-REQUIRED | Confirm the proposed owner for `growth.*` records; the source owner list omits Growth. | Product; Finance; Engineering | Approved schema owner, data boundary, settlement boundary and migration authority. |
| DEC-008 | OWNER-APPROVAL-REQUIRED | Confirm exact phase, scope and audience for HRMS, LMS, Developer Platform and other conditional systems. | Product; Legal; Security; relevant domain owners | Approved phase/scope decision, data classification, role model, release gates and ADR where applicable. HRMS/LMS remain deferred until approval. |
| DEC-009 | OWNER-APPROVAL-REQUIRED | Finalize brand name, logo, typography and icon library. | Product/brand owner | Approved brand decision record and design tokens. |

## 3. Technical decisions and engineering completion

| ID | Status | Decision / unresolved point | Required owner(s) | Closure evidence |
|---|---|---|---|---|
| TECH-001 | OWNER-APPROVAL-REQUIRED | Select the API contract authoring and generation source of truth. | Engineering/API owner | Approved Zod/OpenAPI/JSON Schema workflow, generated-client policy and contract-drift test. |
| TECH-002 | OWNER-APPROVAL-REQUIRED | Decide whether an external authorization library is needed; the documented Phase 0/1 boundary is the in-process NestJS Authorization Module. | Engineering/Security | ADR and proof of concept if a library is selected; otherwise record the in-process decision and rationale. |
| TECH-003 | ENGINEERING-OPEN | Complete migration-ready DDL for the 152-entry schema catalog. | Database/Engineering; domain owners | Per-table columns/types/nullability/defaults, PK/FK/unique/check constraints, indexes, deletion/retention behavior and query patterns where required; reviewed migration and rollback evidence. Source-undefined details must be explicitly designed, not attributed to the source. |
| TECH-004 | ENGINEERING-OPEN | Complete the approved API operation inventory. The 483-page capability map is not an endpoint inventory; the source provides five endpoint examples. | API/Engineering; domain owners | For each operation: method/path, operation ID, request/response schemas, errors, auth/permission, scope, idempotency, pagination, rate limits and tests. |
| TECH-005 | ENGINEERING-OPEN | Complete event and webhook contracts. | Platform/API owners; provider owners | Approved payload schemas, event ownership/versioning, signature and replay controls where applicable, retry/dead-letter policy, deduplication and contract tests. |
| TECH-006 | ENGINEERING-OPEN | Complete operation-to-permission mapping. Five source permission examples are not a full catalogue. | Security; Product; domain owners | Approved action-level permission IDs, resource/tenant/ownership scope, entitlement boundary, delegation rules and audit mapping for every approved operation. |
| TECH-007 | ENGINEERING-OPEN | Review the 483 page-level UI-state profiles and acceptance notes semantically. | Product; UX; QA | Page-by-page source review, approved state mapping, stable test IDs and linked acceptance cases. Current row presence is structural traceability, not semantic sign-off. |
| TECH-008 | ENGINEERING-OPEN | Establish executed test evidence for page, API, event, security, accessibility, performance and migration requirements. | QA; Engineering; Security | Linked test cases, environment/build identity, execution date, result, defects and retest evidence. Do not report proposed acceptance notes as executed tests. |
| TECH-009 | OWNER-APPROVAL-REQUIRED | Finalize identity/session/device behavior, including cookie/token policy, revocation, session visibility, recovery and step-up requirements. | Security; Engineering; Product | Security ADR, Identity Platform/provider evidence and tests for session lifecycle and revocation. |
| TECH-010 | ENGINEERING-OPEN | Pin compatible package/runtime versions and verify the dated source pins at implementation/release time. | Engineering/Release owner | Lockfile, runtime/container digests, compatibility/build tests, security-advisory check date and patch/rollback policy. |
| TECH-011 | ENGINEERING-OPEN | Complete the full authorization specification implementation and security verification. | Security; Engineering | Fail-closed tests, tenant/resource scope tests, privilege-escalation tests, delegation/revocation/cache tests and audit evidence. |

## 4. Financial, legal, privacy and provider gates

These are launch gates, not permission to implement or activate the affected feature. The compliance register is an evidence tracker, not legal advice or certification.

| ID | Status | Capability / unresolved point | Required owner(s) | Closure evidence |
|---|---|---|---|---|
| GATE-001 | BLOCKED | Paid-entry or prize quiz mechanics. | Product; qualified legal/compliance reviewer | Market-specific legal applicability, eligibility/age rules, terms, reward model and written approval before implementation or activation. |
| GATE-002 | BLOCKED | Deposits, payouts, escrow, refunds, chargebacks and other real-money movement. | Finance; qualified legal/compliance reviewer; provider; Security/Operations | Approved accounting/settlement model, provider eligibility and terms, KYC/AML/tax/privacy review, reconciliation and operational controls, test evidence and written launch approval. |
| GATE-003 | OWNER-APPROVAL-REQUIRED | Creator/revenue-share allocation weights, attribution windows, holds/releases, fees, taxes, payout thresholds/cadence and appeal rules. | Product; Finance; qualified legal/tax reviewer | Versioned revenue policy, worked examples, ledger/reconciliation tests and written approval. No percentage or duration is assumed here. |
| GATE-004 | BLOCKED | Ads and advertiser services; ads remain OFF by default. | Product; Privacy; Legal; Finance; Security | Advertiser verification, permitted categories, consent/targeting and user controls, billing/invalid-traffic controls, market review and written activation approval. |
| GATE-005 | BLOCKED | HRMS/LMS collection of personal or sensitive records. | Product; Privacy; Legal; Security; relevant domain owner | Approved purpose/data map, field-level access, notice/consent basis where applicable, retention/deletion schedule, lawful review and phase approval. |
| GATE-006 | EXTERNAL-EVIDENCE-REQUIRED | Payment, courier, identity, email/SMS and other provider selection. | Provider/integration owner; Legal; Security; Finance | Current regional eligibility, terms, fees, SLA, data-processing/security evidence, retention, failure behavior and exit plan. |
| GATE-007 | OWNER-APPROVAL-REQUIRED | AI/ML feature activation and phase. | Product; Privacy; Security; Engineering | Approved data-use and privacy/bias review, explainability and human-review boundary, appeal path, cost model and ADR. No separate Python/ML service is part of the Phase 0/1 default. |

## 5. Production, operational and evidence decisions

| ID | Status | Open value / requirement | Required owner(s) | Closure evidence |
|---|---|---|---|---|
| OPS-001 | NOT-IN-SOURCE | Launch market, deployment region, provider quotas and final topology. | Product; Engineering; Operations; Legal | Approved launch-market and region decision with current provider/region evidence. |
| OPS-002 | NOT-IN-SOURCE | Application and service SLOs, error budgets and alert thresholds. | Engineering; Operations; Product | Measured workload, service-specific SLO/SLI definitions, alert policy and owner approval. |
| OPS-003 | NOT-IN-SOURCE | Per-service RPO/RTO, backup retention and restore objectives. | Operations; Engineering; Finance/Product | Approved service-level targets plus successful backup/restore and DR-drill evidence. |
| OPS-004 | NOT-IN-SOURCE | Capacity, concurrency, RPS, latency, headroom and infrastructure sizing. | Engineering; Operations | Load-test profile/results, bottleneck analysis, capacity model and approved headroom. Do not reuse aspirational user counts as proven capacity. |
| OPS-005 | NOT-IN-SOURCE | Cloud budget, unit economics, cost limits and FinOps alert thresholds. | Finance; Engineering; Product | Cost model based on measured usage, budget approval, cost allocation and alert evidence. |
| OPS-006 | OWNER-APPROVAL-REQUIRED | Incident owners, escalation contacts, response windows and tabletop schedule. | Operations; Security; Product | Named rota/escalation record, incident runbooks and completed tabletop evidence. |
| OPS-007 | OWNER-APPROVAL-REQUIRED | Data retention/deletion schedules, legal holds, privacy requests and audit-log access policy. | Privacy; Legal; Security; domain owners | Approved data-classification/retention matrix, deletion and legal-hold procedures, access controls and test evidence. |
| OPS-008 | ENGINEERING-OPEN | Notification provider guarantees, retry windows, delivery-status semantics and retention. | Platform/Notifications owner; provider owner | Provider evidence and approved delivery contract, failure/retry policy and tests. |
| OPS-009 | ENGINEERING-OPEN | Trust & Safety policy windows, staffing, escalation and executed workflow tests. | Trust & Safety; Legal; Security; Operations | Approved reason codes and policy windows, staffing/escalation plan, evidence controls and tested report/action/appeal flows. |
| OPS-010 | ENGINEERING-OPEN | Security threat model, penetration testing, vulnerability response and release approvals. | Security; Engineering; Operations | Threat model, scoped test report, remediation/retest evidence and release sign-off. |
| OPS-011 | ENGINEERING-OPEN | Accessibility, migration, rollback, load and production-readiness evidence. | UX/Accessibility; QA; Engineering; Operations | Rendered-page and assistive-technology results, migration/rollback rehearsal, load-test evidence and signed readiness checklist. |

## 6. Source-defined implementation boundaries

The following are documented constraints, not unresolved choices unless changed through an approved ADR:

1. Use pnpm workspaces + Turborepo; do not substitute Nx based on earlier discussion.
2. Keep Phase 0/1 TypeScript-first: Next.js/PWA, NestJS modular monolith and PostgreSQL.
3. Use GCP as the documented cloud direction; verify region, quotas, prices and service availability before provisioning.
4. Do not add separate Go/Python services, Redis, OpenSearch, Pub/Sub, Temporal or ClickHouse to the initial baseline without a measured trigger and ADR.
5. Keep gigs inside Jobs; do not create a separate Freelancing module.
6. Keep the Finance ledger authoritative for monetary balances and movements. Points, XP and credits are not cash.
7. Enforce authorization server-side, fail-closed and scope-aware. Navigation visibility and subscription entitlements are not authorization.
8. Do not treat example prices, percentages, limits, roadmap durations or source targets as approved operating values.
9. Do not scaffold conditional modules or provider integrations solely because they appear in the long-term ecosystem.

## 7. Decision record template

Copy this record for each owner decision. Keep the original register ID.

- **ID:**
- **Decision:**
- **Status:** PROPOSED / OWNER-APPROVAL-REQUIRED / APPROVED / REJECTED / DEFERRED
- **Decision owner:**
- **Reviewers:**
- **Chosen option and rationale:**
- **Impact on source/documentation:**
- **Affected files / Page IDs / APIs / tables:**
- **Security, privacy, legal and operational implications:**
- **Evidence / ADR / test links:**
- **Approved by:**
- **Approval date:**
- **Revisit trigger:**

## 8. Closure rule

Do not mark the project implementation-ready while a decision or gate required for the selected launch scope remains open. A deferred capability may remain out of scope for a release only when the exclusion, owner and future activation gate are recorded. Source-parity review completion is not implementation, legal, security, QA or production approval.
