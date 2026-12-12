# Wallet, Finance and Revenue-Control Specification

**Status:** Financial control requirements documented; real-money capabilities remain BLOCKED pending Finance, qualified Legal/Compliance, provider and market approval.  
**Sources:** uploaded Documentation v4.0 (1).pdf Sections 15, 27–28, 32, 37.8–37.9 and 37.21.  
**Related:** [PostgreSQL Database Design](01-postgresql-database-design.md), [Canonical Table Catalog](03-canonical-table-catalog.md), [Table-Level Schema Specification Register](06-table-level-schema-specification-register.md), [API/Event/Webhook Contract Register](05-api-event-webhook-contract-register.md).

## 1. Financial authority and separation of value types

The Wallet ledger is the sole authority for monetary balances and movements. Product modules, earning snapshots, analytics, counters, dashboards and balance projections are not financial authorities and must never create independent cash balances.

| Value type | Meaning | Cash-out |
|---|---|---|
| Cash | Monetary earning/top-up value, subject to approved source and settlement rules | Only if the specific payout path is approved |
| Credits | Platform utility value for approved AI/download/boost/tool consumption | No direct cash-out |
| Pending/Clearing | Amount subject to refund/chargeback/quality/settlement hold | Becomes cash only after approved release rules |
| Escrow | Amount held for an order/gig lifecycle | Release only on approved delivery/milestone/dispute outcome |
| XP/Points | Non-monetary gamification value | No direct cash-out; any conversion to limited credits requires explicit approved policy |

Do not represent XP, points, promotional credits, estimates or pending amounts as withdrawable cash. The platform must display Estimated versus Final distinctly.

## 2. Ledger invariants

Every posted ledger transaction must satisfy all of the following:
1. At least two positive BIGINT minor-unit entries in one currency.
2. Sum of debit equals sum of credit for each transaction and currency.
3. Each entry's account and currency match the transaction rules.
4. Idempotency scope + key is unique.
5. posted_at is immutable after posting.
6. Corrections use linked compensating/reversal entries; never edit or delete posted entries.
7. Only the Wallet service role may post ledger transactions.
8. Balance projections are rebuildable and are never accepted as financial authority.
9. Available funds cannot become negative unless a separately approved receivable/overdraft account and policy exists. No implicit overdraft.
10. Cross-currency movement requires an explicit FX transaction recording source/target currencies, rate source/time and paired ledger postings.

### Posting transaction boundary

A controlled Wallet posting use case:
- Opens one PostgreSQL transaction.
- Locks affected account rows in deterministic order.
- Validates account state, currency, available-funds rule and balanced totals.
- Inserts entries and transitions transaction draft → posted.
- Writes the outbox event atomically.
- Commits only when all invariants pass.

No other module writes Wallet tables. Product modules call the Wallet public application interface/contract and consume its events/projections.

## 3. Money representation and fee calculation

- Store monetary amounts as integer minor units (BIGINT) plus ISO currency code; never floating point.
- Fee/commission percentages use integer basis points.
- FX rates use NUMERIC with an approved precision/rounding rule.
- Fee rule dimensions from the source: Module × Category × Seller/Contributor Level × Plan × Country.
- Fee rules are admin-configurable, effective-dated and versioned; no hard-coded rates.
- Every financial transaction separates Fee, Tax and Net into explicit ledger lines.
- Each invoice/settlement preserves the applied rule version and calculation inputs.
- No example rate, minimum payout, reserve, hold duration, tax rate, threshold or payout schedule is an approved production value.

## 4. Refund and chargeback workflows

### Refund

1. Create refund request against the original payment intent.
2. Validate currency and remaining refundable amount.
3. Persist provider idempotency key.
4. Call provider outside the database transaction.
5. Treat provider timeout as unknown/pending until queried or reconciled.
6. Process provider callback idempotently.
7. On confirmed partial/full refund, post linked compensating ledger entries for the refunded amount.
8. Preserve original payment/order/ledger rows; never mutate history.
9. Reconcile provider statement, payment attempts, refund state and ledger.

### Chargeback/dispute

- Chargeback/dispute is a separate case with evidence, provider deadline, provisional hold/reserve and maker-checker decision.
- Win/release, loss/debit, fee and seller liability are linked adjustments under approved policy.
- No silent clawback; record source, reason, reviewer, approval and notification.
- Evidence access is restricted and retention follows the approved privacy/legal matrix.
- Provider deadlines and response requirements must come from the selected provider's current official terms.

## 5. Payout lifecycle and controls

Lifecycle: requested → risk review → approved (two-person where required) → submitted → settled OR failed/cancelled/reversed.

- Payout requires verified account ownership, eligibility, approved provider/rail, KYC/KYB/tax policy and source-of-funds chain.
- Finance maker/checker principals must be different where dual approval is required.
- Ordinary Admin title does not grant payout approval.
- Every admin action records actor, reason, approver, source-of-funds chain and audit reference.
- Provider timeout means unknown/pending, not failed. Query/reconcile before retrying.
- Provider reference and idempotency prevent duplicate payout.
- Payout thresholds, cadence, reserve, hold period, minimum, currency and fees remain OPEN until Finance/Legal/provider evidence is approved.
- No payout timing promise is made without provider SLA evidence.

## 6. Reconciliation

Reconciliation compares:
- Provider statements and settlement records.
- Internal payment attempts, refunds, payouts and chargebacks.
- Wallet ledger and bank settlement records.

Classify exceptions at minimum:
- Missing transaction.
- Duplicate transaction.
- Amount mismatch.
- Currency mismatch.
- Delayed settlement.
- Fee/FX difference.
- Orphan provider settlement or unmatched internal posting.

Each reconciliation run and item must be reproducible, idempotent, versioned and linked to evidence. Auto-resolve only deterministic exact matches. Exceptions require an owner and signed resolution. Reconciliation frequency, break SLA and escalation thresholds are Finance/SRE decisions; no arbitrary values are inserted.

## 7. Revenue attribution and distribution

The Wallet ledger is the financial source of truth. Earning snapshots are estimates only.

Each eligible earning fact must preserve:
- Immutable source_event_id, source_type and source_id.
- Payee and currency.
- Policy/rule version and effective time.
- Accounting period.
- Eligibility reason and validation status.
- Calculation inputs and source evidence.

The following remain OPEN Product/Finance/Legal decisions and must not be inferred from examples:
- Attribution window and event weighting/caps.
- Membership-pool allocation.
- Author, affiliate and ad share.
- Quality/fraud thresholds.
- Hold/release period.
- Tax, withholding and payout eligibility.

### Deterministic period close

1. Freeze rule version and effective time.
2. Deduplicate source events.
3. Exclude invalid, self, duplicate and refunded events according to approved rules.
4. Calculate eligible net revenue after approved refunds, fees and tax.
5. Allocate weights at minor-unit precision with deterministic residual handling.
6. Produce preview plus count/amount reconciliation.
7. Obtain Finance approval.
8. Post balanced pending/available ledger transactions with idempotency key and source link.

Re-running with the same inputs and rule version must produce identical output. A changed rule creates a new version and adjustment, not mutation of a closed calculation. Fraud signals initially hold/review rather than auto-delete earnings. An approved correction posts a linked reversal/adjustment and immutable audit event; creators receive the policy-defined notification and appeal path.

## 8. Subscription, billing, credits and incentives

- Billing owns plans, subscriptions, invoices/lines, entitlement grants, fee rules and tax profiles.
- Entitlements are centralized and are not authorization permissions.
- Plans/trials/coupons/seats and feature limits must be effective-dated and versioned.
- Subscription revenue recognition, invoice/receipt, tax treatment and cancellation/refund rules require Finance/tax approval for the launch market.
- Promotional credits and reward budgets require explicit source, purpose, cap, expiry, eligibility, usage ledger and reversal policy.
- Credits are not cash and cannot be silently converted to cash.
- Referral credits, creator funds, streak rewards and level-based fee discounts require budget caps and abuse controls.
- No entry-fee loss or chance-based reward mechanism is assumed acceptable; paid-entry/prize quiz remains blocked pending its separate legal/product gate.

## 9. Anti-abuse, fraud and creator protection

- Apply server-side idempotency, deduplication, velocity/risk signals and duplicate/refund review.
- VPN/proxy presence alone is not a rejection reason; decisions need evidence and policy.
- Fraud/plagiarism concerns enter a review/appeal workflow. No automatic clawback without reviewed policy.
- A model score must not silently bill, permanently suppress or auto-refund. Advanced model scoring requires ADR, privacy/bias review, explainable outcome and appeal path.
- Record reviewer, reason, evidence, policy version and outcome; preserve source-to-ledger traceability.
- Thresholds, retention and model activation remain owner decisions with evidence.

## 10. Required finance test suite

| Test | Expected invariant |
|---|---|
| Concurrent posting | Account locks and transaction boundaries preserve balance invariants |
| Duplicate idempotency key, same request | Same outcome; no duplicate posting |
| Duplicate idempotency key, different request | Conflict; no second posting |
| Balanced / unbalanced posting | Balanced accepted; unbalanced rejected |
| Insufficient funds | Reject unless separately approved overdraft policy applies |
| Partial/full refund cap | Total confirmed refunds never exceed refundable amount |
| Duplicate/out-of-order callback | Idempotent state; no terminal-state regression |
| Provider timeout/unknown | No blind retry or false failure |
| Chargeback win/loss | Linked approved adjustment; original ledger immutable |
| Multi-currency / FX | Currency isolation and paired FX postings with approved rate/rounding |
| Payout retry | Provider reference/idempotency prevents duplicate payout |
| Orphan settlement | Reconciliation exception created and owned |
| Reconciliation replay | Same inputs/version produce same results |
| Ledger projection rebuild | Projection matches source ledger; projection never posts money |
| Revenue close replay | Deterministic output for same source events and rule version |
| Late event/refund timing | Correct accounting-period and adjustment behavior |
| Rounding residual | Deterministic allocation and balanced total |
| Held/released/disputed payee | Approved state transitions and audit |
| False-positive appeal | Independent review and linked adjustment where approved |
| Source-to-ledger reconciliation | Every posted amount traces to an eligible source event |

## 11. Finance and legal release gates

Real-money wallet/top-up/payout/escrow, marketplace settlement, refunds/chargebacks and revenue-sharing payout remain disabled until:
- Finance approves accounting policy, ledger chart/account definitions, maker-checker and reconciliation.
- Qualified counsel approves the launch-market entity, payments/stored-value/escrow/FX classification, consumer terms, tax and applicable KYC/AML/KYB obligations.
- A provider confirms in writing business eligibility, market coverage, rails, currencies, fees, settlement, refund/chargeback behavior, data processing and support.
- Privacy/Security approve sensitive data, staff access, retention and incident procedures.
- End-to-end sandbox tests and reconciliation evidence pass.
- Product approves customer-facing disclosures, state transitions and dispute/appeal flows.

This document does not give legal advice or claim Bangladesh regulatory/provider approval. No real-money feature is approved by documentation alone.

## 12. Financial metrics and reporting definitions

The source lists MRR/ARR, ARPU, Free-to-Paid conversion, churn, LTV/CAC, GMV, Take Rate, Contributor Earnings, Payout Latency and Refund/Chargeback Rate.

Before dashboards or financial reports are implemented, each metric must define:
- Formula and numerator/denominator.
- Currency and FX conversion policy.
- Event/source-of-truth and data owner.
- Accounting period/time zone and late-event policy.
- Gross/net, tax/refund/chargeback inclusion.
- Cohort/segment filters and exclusions.
- Refresh cadence, reconciliation and restatement policy.

Do not treat GMV, earning snapshots, ad attribution or analytics projections as recognized revenue or available cash.

## 13. Open decisions and implementation gates

| ID | Item | State |
|---|---|---|
| GATE-002 | Wallet deposits, payouts, escrow, refunds, chargebacks and provider settlement | BLOCKED pending Finance + Legal + provider + KYC/AML/tax + operational approval |
| GATE-003 | Revenue attribution, allocation, holds, reversals, disputes and creator payouts | OPEN pending Product + Finance + Legal policy |
| DEC-006 | Growth schema ownership and affiliate attribution/settlement boundary | OPEN pending Product + Finance + Engineering |
| Finance-001 | Chart of accounts and system ledger account definitions | OPEN pending Finance approval |
| Finance-002 | Fee rules, tax profiles, rounding and effective dating | OPEN pending Finance/tax adviser approval |
| Finance-003 | Reconciliation frequency, exception SLA and escalation | OPEN pending Finance/SRE |
| Finance-004 | Payout provider, rails, currency, threshold, cadence and reserves | OPEN pending current provider and market evidence |
| Finance-005 | Credit/reward budgets, expiry and redemption policy | OPEN pending Product/Finance |
| Finance-006 | Metric definitions and revenue-recognition policy | OPEN pending Finance/Product |

**Current conclusion:** Ledger invariants, refund/chargeback/payout/reconciliation flows and deterministic revenue-close controls are documented. All market-specific monetary values, allocation weights, provider selection, tax/legal applicability and production approval remain OPEN/BLOCKED. No SQL migration, executable ledger or money movement is implemented by this document.
