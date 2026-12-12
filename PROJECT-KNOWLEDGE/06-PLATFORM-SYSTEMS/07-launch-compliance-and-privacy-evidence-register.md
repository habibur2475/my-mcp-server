# Launch Compliance and Privacy Evidence Register

**Status:** OPEN — this is a work register, not legal advice, legal opinion, regulatory assessment or compliance certification.  
**Source:** uploaded Documentation v4.0 (1).pdf Sections 19, 32, 37.5, 37.19–37.21.  
**Initial market context:** Bangladesh is a proposed launch-market context in the source; applicability must be determined by Bangladesh-qualified counsel and the responsible domain owner.

## 1. Purpose and mandatory evidence rule

No law, registration, license, consent basis, tax rate, retention period, notice deadline or provider eligibility is assumed by this document. A feature remains blocked in the relevant market while a material compliance row is OPEN.

Every decision row must contain:
- Jurisdiction and sub-product/feature.
- Current official source URL and exact clause/section.
- Publication/effective date and checked date.
- Factual applicability analysis for the actual entity, data flow and product.
- Decision and customer-facing impact.
- Accountable business owner and qualified reviewer.
- Approval date and evidence link.
- Next review trigger (law/provider/feature/entity/data-flow change).
- Required UI notice, consent, terms or support process.
- Status: OPEN / IN REVIEW / APPROVED / NOT APPLICABLE WITH REASON / BLOCKED.

A source URL alone is not approval. Counsel must document applicability and sign-off.

## 2. Launch-market compliance matrix

| Domain | Questions requiring review | Accountable owner | Minimum evidence before activation | Current status |
|---|---|---|---|---|
| Entity and marketplace model | Platform operator, merchant of record, seller/creator/contractor relationship, local entity/registration, cross-border control | Legal + Finance + Product | Entity/flow diagram, current official source, written counsel opinion, customer terms | OPEN |
| Payments and stored value | Cash-in/out, wallet, credits, escrow, marketplace settlement, merchant acquiring, local rails, cross-border flow | Legal/Compliance + Finance | Written provider eligibility/market coverage, fees/terms, regulatory classification, counsel sign-off | BLOCKED for real-money movement |
| KYC/KYB/AML/sanctions | Which seller/employer/payout tiers require identity checks, screening, monitoring, retention and escalation | Compliance + Legal + Finance | Approved policy, provider data flow/retention, staff access matrix, audit and escalation process | OPEN |
| Tax, invoice and accounting | Platform fees, subscription, digital goods, ads, creator/seller payouts, withholding, cross-border settlement | Bangladesh tax adviser + Finance | Product-by-product tax memo, invoice/receipt samples, approved accounting treatment | OPEN |
| Consumer/e-commerce | Seller disclosures, price/fee/tax display, delivery, cancellation, refund/return, complaints, disputes, pre-order/escrow | Legal + Product/Ops | Counsel-reviewed terms, tested support/refund flow, price and delivery disclosures | OPEN |
| Privacy and data protection | Purpose, lawful basis, consent, access/correction/export/deletion, retention, legal hold, processors, transfers/residency, breach duties | Privacy counsel + Security | Data map, retention schedule, processor DPAs, notice/consent copy, rights workflow, incident plan and written applicability matrix | OPEN |
| Cookies and tracking | Essential vs analytics/advertising cookies, identifiers, consent/withdrawal and preference records | Privacy counsel + Product | Cookie inventory, purpose map, consent UI, preference history and retention | OPEN |
| Children and age | Age eligibility, guardian rules, child safety, age assurance and advertising restrictions | Legal + Trust & Safety + Product | Market-specific age policy, data minimization, guardian/appeal flow and moderation staffing | OPEN |
| UGC, IP and copyright | Notice/takedown/counter-notice, repeat infringer, evidence preservation, creator license, user content rights | Legal + Trust & Safety | Market-specific policy, process owner, evidence retention, appeals and operational staffing | OPEN |
| Ads and advertiser identity | Ad labeling, advertiser verification, archives, targeting, sensitive categories and user controls | Legal + Privacy + Ads | Advertiser verification, allowed/prohibited categories, consent/opt-out evidence, review process and audit | OPEN; ads default OFF |
| SMS/telecom/marketing | OTP sender/provider terms, sender identity, marketing consent/unsubscribe, suppression and delivery rules | Legal + Growth/Ops | Provider registration/terms, consent records, unsubscribe/suppression tests | OPEN |
| Employment and HR data | Employee vs contractor status, employee records, sensitive HR documents, payroll/benefits | Employment counsel + HR/Product | Separately approved scope, field access/retention controls; payroll excluded from MVP | OPEN; HRMS conditional |
| Security and government requests | Incident notice/reporting, logs, lawful request verification, evidence retention/disclosure | Legal + Security | Approved incident and lawful-request playbooks, named contacts, evidence chain | OPEN |
| International data transfers | Data residency, processor/subprocessor, cross-border replication and support access | Privacy counsel + Security + Platform | Data-flow map, provider terms/DPA, transfer analysis and approved region plan | OPEN |
| AI/automated decisions | Data use, profiling, moderation, fraud signals, bias, explanation and appeal | Legal/Privacy + Security + Product | Use-case inventory, impact/risk review, human-review policy, appeal and monitoring evidence | OPEN |

## 3. Feature kill switches and launch blocks

Until the corresponding gate is approved:
- Real-money wallet, top-up, cash-out, payout, escrow and marketplace settlement remain disabled.
- Paid-entry/prize quiz mechanics remain disabled.
- Personalized/retargeted ads, sensitive-category targeting, children's targeting and cross-site identifiers remain disabled.
- Ads default OFF until Product, Privacy, Legal and Finance approval; only the explicitly approved contextual/minimized configuration may be enabled.
- HRMS, payroll/benefits and sensitive employee-data collection remain out of MVP.
- LMS/course paid enrollment and instructor earnings remain conditional/future.
- Developer Platform and outgoing customer webhooks remain later/not MVP.
- AI moderation/fraud decisions must not make high-impact/permanent enforcement or monetary decisions without policy-defined human review unless qualified Legal approves a different process.

A feature flag is an operational control, not a substitute for legal approval or a compliant process.

## 4. Privacy engineering requirements

### 4.1 Data inventory and purpose limitation

For every data field/event, record:
- Data subject and source.
- Purpose and feature.
- Required/optional status and minimization rationale.
- Sensitivity/classification and tenant/resource scope.
- Access roles and service identities.
- Storage location, processor/subprocessor and transfer path.
- Retention trigger/period and deletion/anonymization behavior.
- Legal hold exception and release authority.
- User-facing notice/consent and withdrawal behavior.
- Audit and incident handling.

Do not collect a field because it may be useful later. Do not use one product's data for a new purpose without the required review.

### 4.2 User rights and data lifecycle

The platform must define and test:
- Access/export request intake, identity verification and delivery.
- Correction workflow and source-of-truth owner.
- Deletion request orchestration across canonical data, projections, search, media, backups and connected processors.
- Exceptions for legal hold, financial records, fraud/safety evidence and other approved retention requirements.
- Consent and preference history, including withdrawal.
- Request status, owner, deadline only when legally verified, and audit trail.

No retention duration or statutory deadline is invented here.

### 4.3 Security and privacy defaults

- Minimize data in API/event payloads and logs.
- Encrypt sensitive records and restrict access to named service/staff roles.
- No passwords, MFA secrets, bearer/refresh tokens, card PAN/CVV or raw bank credentials in application database.
- Do not put email/phone, tokens or raw financial credentials in broad domain events.
- Raw provider webhook bodies are not retained by default; store required/redacted data or payload hashes subject to approved policy.
- Precise location is not collected by default for device metadata.
- Staff access to KYC, HR, Trust & Safety and financial evidence is least-privilege and audited.
- Shared caches must not leak private or cross-tenant responses.
- Logs and telemetry must be redacted and access-controlled.

## 5. Advertising privacy controls

- Contextual/minimized advertising is the privacy-safe baseline, subject to market review.
- Personalization, retargeting, sensitive categories, children's targeting and cross-site identifiers remain OFF until applicable legal and consent review.
- User controls include “Why am I seeing this ad?”, Hide/Report Ad and ad-topic/personalization preferences.
- Consent/opt-out withdrawal history and user choices are auditable.
- Ads are prohibited in Checkout, Payment/Wallet, Messenger Chat, Account/Security Settings and children's accounts per the source.
- Fraud uses deduplicated events, server/provider corroboration, velocity/quality review, evidence and appeal; a model score cannot silently bill or auto-refund.
- Ad metrics must define denominator/source and remain separate from organic engagement.
- No DMCA, DSA or other foreign-law compliance claim without counsel confirming applicability.

## 6. Moderation, notice and appeal controls

Report lifecycle: submitted → triaged → assigned → evidence review → action/no-action → closed.

Every content/account action records:
- Policy version and reason code.
- Scope, actor and timestamp.
- Evidence reference and owning module.
- Explicit state: visible, limited, removed, restored or account restricted.
- Owner-module event and immutable audit record.

Appeal lifecycle: submitted → eligibility check → independent reviewer assigned where practicable → evidence/response → upheld/reversed/modified → requester and owner-module notification.

Evidence access is least-privilege. Appeal windows, queue priorities, child-safety escalation and retention are market/legal/operations decisions, not guessed durations. Automated classifiers may prioritize/label; high-impact/permanent enforcement, payout/fraud conclusions or legal takedown require policy-defined human review unless Legal approves otherwise.

## 7. Provider and processor due diligence

For each provider/processor, capture:
- Exact product/service and data flow.
- Supported countries, merchant/account eligibility and service limitations.
- Official current terms, pricing, SLA and support/escalation.
- Security controls, certifications/assurance and incident notification terms.
- DPA/subprocessor list, data residency and transfer mechanism.
- Retention/deletion and export behavior.
- Authentication/signature/rotation/replay behavior for integrations.
- Sandbox evidence, failure modes, rate limits and quotas.
- Exit/portability and data deletion confirmation.
- Business owner, reviewer, approval date and renewal trigger.

Do not select a provider from marketing claims or assume regional availability.

## 8. Incident and lawful-request readiness

Before launch, Security and Legal must approve:
- Incident severity and escalation roles.
- Detection, containment, evidence preservation and recovery workflow.
- Customer/regulator/partner notification decision process and verified deadlines.
- Security contact and on-call ownership.
- Lawful government request authenticity, jurisdiction and scope verification.
- Minimization, disclosure approval, evidence chain and audit.
- Post-incident review and corrective-action tracking.

No statutory reporting deadline is specified in this register.

## 9. Evidence record template

| Field | Value to record |
|---|---|
| Decision ID | Unique stable ID |
| Jurisdiction / feature | Country + exact sub-product/data flow |
| Question | Specific legal/privacy/provider question |
| Official source | URL + clause + publication/effective date |
| Checked date | Date source was checked |
| Applicability | Facts and reasoning for this product/entity |
| Decision | Required control / not applicable with reason |
| User impact | Notice, consent, terms, UI or support copy |
| Owner | Accountable internal owner |
| Reviewer | Qualified counsel/provider/security reviewer |
| Approval | Date + written sign-off evidence |
| Next review | Trigger and owner |
| Status | OPEN / IN REVIEW / APPROVED / NOT APPLICABLE WITH REASON / BLOCKED |

## 10. Release acceptance gate

A market/feature may be enabled only when:
1. Every material compliance row has a signed applicability decision.
2. Product terms, notices, consent and support flows match the approved decision.
3. Data map, retention/deletion, processor agreements and access controls are approved.
4. Provider eligibility and contract evidence are current.
5. Required operational staffing, incident and appeal processes exist.
6. Security/privacy tests pass and evidence is attached.
7. Feature flags, kill switch and rollback behavior are tested.
8. Product, Legal/Privacy, Security and relevant Finance/Operations owners sign off.

**Current conclusion:** The source-defined compliance and privacy workstreams are organized into a reviewable evidence register. All jurisdiction-specific legal conclusions, provider decisions, retention periods, age rules, tax treatments, consent copy and operational sign-offs remain OPEN until qualified owners supply current evidence. No compliance certification is claimed.
