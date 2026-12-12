# UI State and Acceptance-Test Specification

**Status:** Source-aligned baseline; page-by-page state assignment and executed tests remain OPEN.  
**Sources:** uploaded Documentation v4.0 (1).pdf Sections 6, 36, 37.4 and 37.12.  
**Related:** [Page Catalog](../08-PAGE-CATALOG/README.md), [Page/API/Permission/UI-State Traceability Register](../08-PAGE-CATALOG/13-page-api-permission-ui-state-register.md), [Page-to-API Capability Map](../08-PAGE-CATALOG/14-page-api-capability-map.md), [Implementation Specification and Acceptance Gates](01-implementation-specification-acceptance-gates.md).

## 1. Purpose and rule

Every Page ID must have a page-family classification, required UI states, permission behavior, data dependencies, failure behavior, accessibility checks and acceptance criteria. A generic Loading/Empty/Error/403/404 set is insufficient for complex workflows.

This document defines reusable state and test standards. It does not claim that all 483 pages have been individually tested or that conditional HRMS/LMS/Developer Platform pages are approved for MVP.

## 2. Shared state catalogue

| State | Meaning | Required UI behavior |
|---|---|---|
| Idle | No request/action currently running | Stable initial content or action affordance |
| Loading | Initial data retrieval | Skeleton shaped like final content; avoid layout shift |
| Empty | No records exist | Explain why empty and provide one relevant next action if permitted |
| No results | Query/filter returned no matches | Preserve query/filter and provide clear reset/change action |
| Stale / Refreshing | Existing content is shown while revalidation occurs | Mark refresh state without hiding valid content; avoid duplicate action |
| Field validation | Input invalid or incomplete | Inline field error, accessible association, focus first invalid field |
| Saving | User mutation submitted | Disable duplicate submission; retain entered data |
| Queued / Processing | Async work accepted but not complete | Show truthful pending state; do not imply completion |
| Success / Receipt | Server confirms completion | Show durable result/reference and next safe action |
| Retryable error | Temporary failure and retry is safe | Explain retry; preserve idempotency and user input |
| Terminal error | Action cannot complete without correction/support | Explain next step; no blind retry |
| Offline | Network unavailable | Show offline status; do not imply server persistence |
| Partial failure | Some independent content/actions failed | Preserve successful portions and identify failed part |
| Session expired / 401 | Authentication is no longer valid | Safe reauthentication path; preserve only safe draft state |
| Step-up required | Sensitive action needs reauthentication/MFA | Explain action and required assurance; cancellation remains available |
| Forbidden / 403 | Authenticated principal lacks permission | Do not expose restricted data; show request/access path only if policy permits |
| Not found / 404 | Resource absent or intentionally hidden | Consistent privacy-preserving response |
| Conflict / 409 | State/version/idempotency conflict | Explain conflict and safe refresh/review path |
| Rate limited / 429 | Request limit reached | Show wait/retry guidance only from approved server policy |
| Unavailable / 503 | Service unavailable | Safe retry guidance; retain no false success |
| Locked / Suspended | Account/resource restricted | Explain status, appeal/support path and effective period when known |
| Expired / Cancelled / Refunded | Business lifecycle terminal or changed | Show authoritative state, timestamp and related receipt/reference |
| Quarantined upload | Media is under scan/review | Do not publish/serve as approved; show pending review state |
| Rejected upload | Media failed policy/technical review | Show safe reason category and resubmission path where allowed |

## 3. Page-family state matrix

The family assignment below is a baseline. Every Page ID in the traceability register must be mapped to one or more applicable families and states. Do not assume every state applies to every page.

| Page family | Mandatory state coverage beyond shared loading/empty/error | Critical acceptance behavior |
|---|---|---|
| Authentication / account | Field errors, enumeration-safe response, throttled, expired session, MFA/step-up, recovery pending/denied, locked/suspended | No account/email/phone enumeration; recovery tokens single-use; rate limits; session assurance enforced |
| Profile / settings | Saving, stale data, conflict, forbidden, session expired, verification pending | Ownership checks; sensitive changes require re-verification/step-up; consent changes auditable |
| Feed / social content | First load, no results, stale cursor, offline/partial failure, retry, hidden/restricted content | Visibility/block/mute filters before ranking; cursor scoped to user/filter/version |
| Messenger / realtime | Connecting, reconnecting, send queued/sent/failed, delivery/read state only if supported, member removed, blocked, attachment quarantined | Conversation membership and block policy enforced on every operation; reconnect does not duplicate messages |
| Quiz / assessment | Draft/review/published, attempt in progress, submitted, scoring pending, result, retake denied/allowed, appeal | Server-side answer key/scoring; immutable attempt/version semantics; idempotent submit |
| Forum | Thread locked, moved, removed, report submitted, moderation pending, appeal | Assigned moderation scope; state transition and audit reason; preserve evidence |
| Commerce / checkout | Price/state conflict, inventory unavailable/reserved, pending provider, duplicate submission, delayed callback, paid/failed, refund/dispute/chargeback | Server prices/tax; idempotency; provider timeout means pending/unknown until reconciled; never duplicate charge |
| Jobs / applications / gigs | Draft/published/closed job, application submitted/withdrawn, review state, interview scheduled, contract/milestone state, dispute | Company/resource scope; applicant privacy; state/version conflict; no unauthorized applicant disclosure |
| Stock Media | Upload progress, quarantined, rejected, edit/resubmit, licensed/download granted, revoked | Scan and rights review before availability; license/download authorization checked server-side |
| Blog / publishing | Draft/review/published/scheduled, revision conflict, takedown/demonetized, partner eligibility, earnings hold | Immutable/versioned publishing history; partner entitlement and policy review; earnings snapshot not ledger |
| Tools | Input validation, processing, queued, result, timeout, quota exhausted, export/download expired | Tool-specific input limits, abuse/rate limits, privacy classification and retention |
| Wallet / billing | Pending, posted, failed, held, reversed, refund, payout review, reconciliation mismatch | Ledger authority, immutable posted entries, idempotency, maker/checker, no false settlement state |
| Ads / advertiser | Draft/review/approved/rejected/paused, budget reserved/exhausted, invoice/refund | Ads default OFF until gates pass; no sensitive targeting; advertiser scope and billing controls |
| Support / trust & safety | Report submitted, triaged, assigned, evidence review, action/no-action, appeal submitted/decided | Least-privilege evidence access, reviewer conflict controls, immutable audit and safe notifications |
| Admin / staff | Role denied, stale version, dual approval pending, break-glass active/expired, appeal state, service unavailable | MFA/step-up; assigned scope; reasoned audited actions; no Admin-title bypass |
| Organization / HRMS (conditional) | Invite pending/accepted/expired/revoked, approval pending, joiner/mover/leaver, leave/request states | Tenant isolation, no self-approval for privileged access, restricted HR fields and audit |
| LMS (conditional) | Enrollment state, version frozen, progress saved/resumed, assessment attempt/result, certificate issued/revoked | Server-validated progress, immutable course version, answer-key protection and idempotent enrollment |
| Developer Platform (later) | App pending/approved/revoked, scope change, secret rotated, webhook attempt failed/retried/replayed | Secret shown once, encrypted storage, delivery redaction, replay audit and endpoint ownership |

## 4. Global layout, responsive and design-system requirements

### 4.1 Breakpoints from source

| Device | Width | Layout |
|---|---:|---|
| Mobile | 320–639 px | One column, bottom navigation, full-width cards |
| Tablet | 640–1023 px | One or two columns, collapsible sidebar |
| Laptop | 1024–1439 px | Three columns where the page family requires sidebar/content/widgets |
| Desktop / 4K | 1440 px and above | Centered max-width container and controlled three-column layout |

The exact container widths, breakpoints at boundary values and per-page exceptions must be encoded in design tokens after UX approval; do not introduce inconsistent page-specific breakpoints.

### 4.2 Shared design-system rules

- Design tokens: color, 4 px spacing grid, radius, shadow and typography through CSS variables; Light, Dark and High Contrast themes.
- UI font direction: Inter; heading direction: Plus Jakarta Sans; fallback Noto Sans family for Bengali, Arabic and Devanagari; font-display swap.
- Shared components: Button, Input, Select, Modal, Drawer, Toast, Tabs, Card, Ads Card, Avatar, Badge, Skeleton, Table, DataGrid, Chart, RichTextEditor, ImageUploader, InfiniteList, EmptyState and ErrorState.
- Lists require skeleton loading, infinite scroll or virtualization where appropriate, Empty State and Error + Retry.
- Default source language is English; locale support must use translation keys rather than hard-coded UI strings. RTL-ready layout and localized date/number/currency formatting.
- PWA installability, offline fallback and Web Push are product requirements; actual browser/provider capability must be verified at implementation.
- Common layout: TopBar + Tab Bar (bottom on mobile), breadcrumbs on deep pages and footer on public pages.
- Keep the primary content in the first viewport and one primary CTA per view unless the workflow requires otherwise.
- Dashboard sidebars are collapsible; do not make hover the only way to reveal navigation on touch or keyboard devices.

## 5. Accessibility and interaction acceptance

Every page-family test must cover:
- Keyboard-only navigation and visible focus indicator.
- Screen-reader names, roles, state and error announcements.
- Minimum 44 px touch target where the source requires it.
- Alt text or decorative-image semantics.
- Correct focus placement/return for modal, drawer, toast and validation.
- Color contrast in Light, Dark and High Contrast themes.
- Reduced-motion preference; no essential information conveyed only by motion.
- Zoom/reflow and responsive behavior from 320 px upward.
- Accessible loading, queued, success and error announcements without repeated noisy updates.
- Form labels, instructions and field-level errors programmatically associated with controls.

Accessibility conformance must be tested on rendered pages and assistive technology; a component checklist alone is not proof of WCAG conformance.

## 6. Page-level state specification template

Complete one record for every Page ID. Link the record to the Page Catalog and API/Permission/UI-State Traceability Register.

| Field | Required content |
|---|---|
| Page ID / route | Stable TP ID and canonical route; route collision status where applicable |
| Page family | One primary family and optional secondary family |
| Audience/access | Guest, authenticated user, capability role, scoped membership or staff; exact permission reference |
| Data owner | Canonical module/schema owner and API operation IDs |
| Initial state | Idle/loading/skeleton and first-render behavior |
| Empty/no-results | Distinguish no data from no matching search and no access |
| Mutation states | Validation, saving, queued/processing, success/receipt |
| Failure states | Retryable/terminal, offline/partial, 401/403/404/409/429/503 |
| Domain states | Workflow-specific states from Section 3 |
| Recovery | Retry, refresh, reauthenticate, appeal, support or safe cancel |
| Accessibility | Keyboard, screen reader, focus, target, contrast, reduced motion |
| Responsive | Mobile/tablet/laptop/desktop behavior |
| Analytics/audit | Minimal event and audit requirements; no unnecessary PII |
| Acceptance criteria | Observable, testable Given/When/Then statements |
| Test references | Unit/integration/contract/E2E/visual/accessibility IDs |
| Owner/reviewer | Product/UX, domain Engineering, Security/Privacy as needed |
| Status | OPEN / IN REVIEW / APPROVED / DEFERRED |

## 7. Acceptance criteria template

Use testable statements. Example format (illustrative only):

- Given an authenticated user with permission and ownership of a resource, when the user opens the resource, then the page returns only fields authorized for that principal and scope.
- Given the same user supplies a resource identifier from another tenant, when the request is made, then the server denies it without revealing protected resource existence.
- Given a mutation is submitted and the provider outcome is unknown, when the client refreshes, then the UI shows pending/reconciliation state and does not invite an unsafe duplicate operation.
- Given a list has no matching records, when the query completes, then the page shows No Results rather than an Empty Account state and preserves the active filters.
- Given the session expires during a sensitive action, when the user returns from reauthentication, then the action is not silently repeated unless its idempotency contract proves safe.

Each real page must replace generic examples with its own approved business rules, permissions and API contract.

## 8. Test traceability and CI acceptance

| Test layer | Required scope |
|---|---|
| Unit | State reducers, validation, formatting, policy decisions and domain transition rules |
| Integration | API/data ownership, authorization scope, idempotency, transaction and provider adapters |
| Contract | OpenAPI request/response, event schema compatibility, generated-client drift |
| E2E | Primary user journeys, denied access, failure/retry, session expiry and workflow states |
| Visual | Loading, empty, error, permission-denied, modal/drawer and responsive snapshots |
| Accessibility | Keyboard, screen reader, focus, contrast, target size, reduced motion and reflow |
| Security | IDOR/cross-tenant, CSRF/XSS/input, role escalation, session/recovery and sensitive-data leakage |
| Performance | Approved signed load target; representative data and device/network profiles |
| Migration | Migration lint, production-like rehearsal on anonymized representative data, backfill and recovery |

CI acceptance from the source includes type/lint/build; unit/integration/contract/E2E; permission/IDOR; ledger invariants for money paths; migration lint and rehearsal; dependency/secret/SAST/container scans; accessibility/visual states; failure/retry/idempotency tests; and approved load-target tests.

The source's numeric coverage percentages are proposed team policy until the Engineering owner approves them. Risk-based critical-path coverage and invariant tests remain mandatory; a percentage alone does not prove correctness.

## 9. Definition of Ready and Done

### Definition of Ready
- Named owner, scope and phase.
- Wireframe and Page ID.
- Full applicable UI states and recovery behavior.
- OpenAPI/event schemas and data owner.
- Authorization matrix, privacy class and security requirements.
- Success/error/failure behavior and test plan.
- Dashboards/alerts, migration/backfill and operational/rollback plan.
- Legal/provider gate where money, ads, identity or regulated data is involved.

### Definition of Done
- Approved design and page behavior.
- Implemented API contract and server-side authorization.
- Unit/integration/contract/E2E tests pass.
- Accessibility and visual state checks pass.
- Performance budget and security review pass.
- Documentation, runbook and monitoring are complete.
- Required domain/Product/Security/SRE/Finance/Legal approvals are recorded.
- Feature flag remains OFF until approved release gate passes.

## 10. Page-state completion register

The existing 483-row Page/API/Permission/UI-State Traceability Register remains the authoritative Page ID index. This specification establishes the required detail for each page family, but it does not falsely mark all 483 rows complete.

Required closure workflow:
1. Assign every Page ID to a family.
2. Map each page to exact applicable state IDs from Section 2 and domain-specific states from Section 3.
3. Link each action to an approved API operation and permission.
4. Add acceptance criteria and test IDs.
5. Mark conditional HRMS/LMS/Developer Platform pages DEFERRED unless their product/phase gates are approved.
6. Run a consistency check across Page Catalog, API map, permission catalogue, route register and tests.
7. Attach executed test evidence only after implementation exists.

**Current conclusion:** The shared state catalogue, page-family matrix, responsive/accessibility rules and acceptance workflow are documented. Individual page-state assignment, rendered accessibility checks, executed E2E/visual tests and phase approvals remain OPEN.
