# Trust & Safety, Moderation and Appeals Specification

**Status:** Core platform safety workflow documented; market-specific policies, staffing, thresholds and appeal windows remain OPEN.  
**Sources:** uploaded Documentation v4.0 (1).pdf Sections 7, 19, 29, 32, 36, 37.5, 37.19–37.20 and 37.21.  
**Related:** [Launch Compliance and Privacy Evidence Register](../06-PLATFORM-SYSTEMS/07-launch-compliance-and-privacy-evidence-register.md), [Authorization Specification](../06-PLATFORM-SYSTEMS/06-authorization-access-control-specification.md), [UI State and Acceptance Tests](../07-IMPLEMENTATION/02-ui-state-and-acceptance-test-specification.md).

## 1. Purpose and ownership

Trust & Safety provides platform-wide report intake, triage, case assignment, evidence review, moderation decisions, appeals, safety escalation and transparency reporting.

Canonical records belong to trust_safety schema: reports, moderation_cases, case_events and appeals. The owner module retains canonical content/account/business records. Trust & Safety references the target by type and ID and issues an owner-module event/API command; it does not directly mutate another module's database tables.

Platform safety capability is shared, but evidence and case decisions are restricted to authorized Trust & Safety staff.

## 2. Report lifecycle

submitted → triaged → assigned → evidence review → action/no-action → closed.

Every report must capture, where applicable:
- Reporter reference or permitted anonymous/reporting mode.
- Target type and target ID.
- Reason code and policy version.
- Evidence reference, not an unrestricted evidence copy.
- Submission time, locale and safe context.
- Status, assigned queue/reviewer and audit events.

Duplicate reports must be deduplicated or linked without suppressing legitimate independent reports. Malicious/abusive reports are handled under policy; reporting must not expose reporter identity to the reported party unless an approved process requires it.

## 3. Moderation action model

Explicit target/account states include:
- visible
- limited
- removed
- restored
- account restricted

Every action records:
- Policy version and reason code.
- Scope and target reference.
- Actor/reviewer and timestamp.
- Evidence reference and decision rationale classification.
- Owner-module event/command and resulting state/version.
- Notification outcome and audit correlation ID.

Do not directly delete evidence or audit history. A correction/restoration creates a new event and linked decision record. State transitions are version-checked; stale updates return conflict rather than overwriting a newer decision.

## 4. Human review and automated classifiers

Automated classifiers may prioritize, label or route reports. They must not independently make high-impact/permanent enforcement, payout/fraud conclusions or legal takedown decisions unless qualified Legal approves a different process for the applicable market.

For human-reviewed decisions:
- Reviewer has explicit staff role and assigned queue/scope.
- Reviewer conflict is checked; appeal reviewer should be independent from original decision maker where practicable.
- High-impact decision includes policy version, reason and evidence reference.
- Model score is not the sole reason for a financial charge, payout hold or permanent account action.
- Human override and model-assisted decision are auditable.
- False positives have an appeal/correction path.

AI moderation service/model remains subject to phase approval, lawful data use, privacy/bias/safety evaluation, measurable benefit, human review, cost and ADR. No Python service is part of Phase 0/1 by default.

## 5. Appeals lifecycle

submitted → eligibility check → independent reviewer assigned (not original decision maker where practicable) → evidence/response → upheld/reversed/modified → notify requester and owner module.

Each appeal records:
- Original case/decision and policy version.
- Appellant and eligibility result.
- Reviewer and conflict check.
- Evidence/response references and timestamps.
- Decision, reason code and changed target state.
- Owner-module event and notification result.
- Audit history.

Appeal time window, queue priority, response SLA and child-safety escalation are market/legal/operations decisions. Do not invent numeric windows or staffing guarantees.

## 6. Evidence access, privacy and retention

- Evidence access is least-privilege, purpose-bound and audited.
- Sensitive KYC, child-safety, private messages and HR/financial records remain in their owning restricted domains; Trust & Safety receives only the minimum evidence reference/data required for a case.
- Do not copy full private content or identity documents into broad event payloads or logs.
- Retention and legal hold follow the approved data-classification matrix.
- Reporter safety and anti-retaliation must be considered in UI, notifications and staff workflows.
- Evidence export/download requires explicit scope, reason and audit.
- User data rights/deletion requests must reconcile with lawful evidence preservation/legal hold under counsel-approved policy.

## 7. Notice, takedown and intellectual property

The platform must define market-specific workflows for notice, takedown, counter-notice, repeat-infringer handling, creator licensing and evidence preservation.

Do not claim DMCA, DSA or any foreign-law compliance unless qualified counsel confirms applicability and scope. Legal takedown decisions require policy-defined human review unless Legal approves another process.

The process must specify:
- Intake channel and required notice fields.
- Target identification and jurisdiction.
- Rights/authority verification.
- Temporary restriction criteria, if any.
- Notice to affected user and permitted disclosure.
- Counter-notice/appeal path.
- Repeat-infringer policy and evidence retention.
- Final decision owner and audit record.

## 8. Child safety and urgent escalation

Child-safety policy, age/guardian rules, escalation severity, specialist staffing, reporting channel and lawful notification requirements must be approved for each launch market. Do not invent statutory deadlines or claim compliance.

Access to child-safety reports/evidence is restricted to specifically authorized staff. Staff access, exports, decisions and handoffs are audited. General moderation queues must not expose sensitive child-safety evidence.

## 9. Cross-module integration

- Social: post/comment/profile/group/page restrictions; Social remains owner of canonical content and graph.
- Messenger: conversation/message restrictions use Social owner contracts; staff evidence access is separately scoped and logged.
- Forum: thread/reply lock, move, removal and restoration are Forum-owned state changes.
- Commerce/Jobs/Stock Media/Blog: review actions use the relevant owner module's public command/API/event contract.
- Wallet/Finance: Trust & Safety can submit a risk/case signal, but cannot directly post ledger entries, claw back money or alter payout state. Finance policy and maker/checker govern monetary actions.
- Ads: creative review, advertiser verification and category/placement restrictions are Ads-owned decisions under legal/privacy/Finance gates.
- Notifications: user notices are delivered through Platform notification capability; delivery status is auditable.

## 10. Required moderation and appeal tests

| Test | Expected behavior |
|---|---|
| Duplicate report | Idempotent handling or linked duplicate; no duplicate enforcement |
| Malicious report | Abuse handled under policy; no automatic punishment of target |
| Reviewer conflict | Conflict detected; independent assignment where practicable |
| Unauthorized evidence access | Deny and audit |
| Cross-tenant case access | Deny without data leakage |
| Appeal after account change | Re-check current identity/scope; preserve case history |
| Restore/republication | Owner module receives versioned command/event; prior decision retained |
| Missed notification | Delivery retry/status tracked; decision remains auditable |
| Policy version change | Historical decision retains original version |
| Automated false positive | Human review/appeal path; no irreversible automatic enforcement |
| Legal takedown | Authority/scope verified; reviewer and evidence recorded |
| Reporter safety | Restricted identity disclosure and anti-retaliation controls |
| Evidence retention/legal hold | Deletion request follows approved hold/retention policy |
| Audit reconstruction | Full actor/action/time/policy/target chain can be reconstructed |

## 11. Admin and operational requirements

Admin surfaces include unified safety queue, severity filters, assigned review queues, appeals, legal/IP notice handling, evidence panel, policy versioning, transparency reporting and audit history.

Operational readiness requires:
- Named policy owner and reviewer roles.
- Staff training and access review.
- Escalation tree and incident contacts.
- Queue volume/age and missed-notification monitoring.
- Evidence access logs and retention controls.
- Appeal independence and conflict review.
- Approved response/appeal windows and market-specific staffing.
- Kill switch for unsafe automated moderation behavior.

SLA values and staffing ratios remain OPEN until Operations/Product approve them.

## 12. Release gate and open decisions

| ID | Decision | Owner | Required closure |
|---|---|---|---|
| TS-001 | Reason-code taxonomy and policy versioning | Trust & Safety + Legal + Product | Versioned policy catalogue, scope and user-facing explanations |
| TS-002 | Appeal windows and queue priorities | Trust & Safety + Legal + Ops | Market-specific written policy, staffing and tested notification |
| TS-003 | Child-safety escalation | Legal + Trust & Safety | Age/guardian policy, specialist staffing and approved escalation |
| TS-004 | Notice/takedown/counter-notice | Legal + Trust & Safety | Jurisdictional applicability, intake/evidence/appeal workflow |
| TS-005 | Automated classifier activation | Product + Security/Privacy + Trust & Safety | ADR, bias/privacy/safety evaluation, human review and appeal |
| TS-006 | Evidence retention/legal hold | Privacy counsel + Security + Trust & Safety | Data class, retention schedule, access matrix and legal hold process |
| TS-007 | Cross-module enforcement contracts | Domain owners + Trust & Safety | Versioned APIs/events, idempotency and owner-module tests |

**Current conclusion:** Report, moderation, appeal, evidence, cross-module and safety test requirements are documented. Exact policy taxonomy, appeal windows, child-safety staffing, legal applicability, retention and automation activation remain OPEN. This document does not claim legal compliance or deployed moderation capability.
