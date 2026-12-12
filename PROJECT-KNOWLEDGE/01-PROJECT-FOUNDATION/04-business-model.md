# Business Model

**Document:** Business Model  
**Version:** 2.1  
**Status:** Draft  
**Category:** Project Foundation  
**Last Updated:** 2026-12-12

---

## 1. Purpose

This document defines how the platform creates economic value, generates revenue, charges for services, allocates eligible earnings, and maintains financial sustainability.

It establishes platform-wide commercial principles and the responsibilities that business modules and the Finance domain must follow.

Detailed accounting policies, ledger structures, payment-provider integrations, tax treatment, wallet operations, and payout procedures belong in the dedicated Finance and Economy specifications.

## 2. Business Model Vision

The platform will provide a unified environment where individuals, professionals, creators, educators, businesses, organizations, buyers, sellers, and service providers can participate in legitimate economic activities.

The platform may earn revenue by providing subscriptions, marketplace infrastructure, commercial services, advertising, recruitment tools, digital products, productivity services, and enterprise capabilities.

Participants may receive payments for verified sales, completed services, licensed assets, eligible content programs, subscriptions, and other approved commercial activities.

**Core principle: Every platform revenue amount and participant payable must have a valid business source, a defined rule, and an auditable record.**

## 3. Business Model Principles

1. **Real economic value:** Commercial activity must represent an actual product, service, right, or other legitimate value.
2. **Transparent terms:** Prices, fees, commissions, deductions, renewal terms, and refund conditions must be disclosed before commitment.
3. **Verifiable earnings:** Every payable amount must be linked to a valid transaction or an explicitly funded program.
4. **No artificial liabilities:** The platform must not create earnings or rewards without an identifiable funding source and approved liability.
5. **No chance-based earning:** Gambling or random chance must not be used as an earning model.
6. **Fair allocation:** Allocation rules must be explicit, versioned, and consistently applied.
7. **Financial integrity:** The Finance domain must maintain authoritative, reconcilable financial records.
8. **Refund accountability:** Refunds, disputes, and reversals must adjust the original financial allocations through traceable records.
9. **Sustainable operations:** Commercial decisions must account for costs, liabilities, risks, and operational capacity.
10. **Controlled configuration:** Pricing and financial policies must be configurable through validated and authorized controls, not scattered hardcoded values.

## 4. Business Participants

One account may participate in multiple business capacities.

| Participant | Typical activity |
|---|---|
| General user | Uses platform features and services |
| Subscriber | Pays for subscriptions or premium access |
| Buyer | Purchases products, services, or digital assets |
| Seller | Lists and sells products |
| Freelancer | Provides contracted services |
| Employer | Purchases recruitment or job-publishing services |
| Creator | Publishes content and participates in eligible programs |
| Educator | Provides learning resources or paid educational services |
| Publisher | Publishes articles and other digital publications |
| Digital contributor | Licenses or sells creative assets |
| Advertiser | Purchases advertising or promotional services |
| Organization | Purchases organizational or enterprise services |
| Affiliate partner | Refers qualifying customers under an approved program |

These are business participant categories, not a fixed application role list. Identity, authorization, verification, entitlements, and financial eligibility must remain separate concerns.

## 5. Revenue Streams

The platform may enable the following revenue streams. Inclusion in this document does not mean every stream must be launched initially.

### 5.1 Subscriptions

Paid access may be offered through individual, professional, creator, seller, learning, organization, or enterprise plans.

Each plan must define its included features, limits, billing period, renewal behavior, cancellation terms, applicable taxes, and refund policy.

Collected subscription payments must be accounted for according to the applicable service period and revenue-recognition policy. Collection alone must not automatically be treated as fully earned revenue.

### 5.2 Marketplace Commissions

The platform may charge commissions on eligible transactions involving physical products, digital assets, freelance services, learning products, or other approved marketplace activities.

Each marketplace must define its commission basis, fee payer, applicable deductions, settlement conditions, and refund treatment.

### 5.3 Freelance Service Fees

The platform may charge clients, freelancers, or both for facilitating eligible freelance transactions.

Fee models may include percentage-based, fixed, or contract-specific fees. The fee payer and calculation basis must be disclosed before the relevant contract or payment is confirmed.

Client funds associated with an active contract must not be treated as platform revenue merely because the platform processes or holds them.

### 5.4 Advertising and Promotion

Potential advertising products include display placements, sponsored content, promoted listings, video advertisements, search placements, and campaign-based promotions.

Advertising revenue sharing is permitted only through a documented program with a defined funding source, eligibility criteria, measurement rules, fraud controls, allocation policy, and settlement process.

### 5.5 Employer and Recruitment Services

Potential services include paid job postings, featured listings, employer subscriptions, recruitment tools, candidate-management capabilities, and organization packages.

Payment for a recruitment service must not be represented as a guarantee of hiring outcomes.

### 5.6 Premium Tools and Usage-Based Services

The platform may charge for advanced tools, processing capacity, storage, API access, AI-assisted features, batch operations, and other metered services.

Billable usage must be measured from authoritative service records. The billing policy must define treatment of failed, cancelled, retried, or partially completed operations.

### 5.7 Learning and Publishing

Potential revenue sources include paid courses, premium learning resources, subscriptions, paid publications, educational services, and approved sponsorships.

Learning participation, quiz completion, content publication, or engagement must not automatically create payable earnings unless an explicitly funded program defines the eligibility and calculation rules.

### 5.8 Digital Asset Licensing

The platform may facilitate sales and licenses for approved creative assets.

The commercial policy must define asset ownership requirements, license terms, pricing, discounts, platform fees, contributor royalties, refunds, and permitted usage.

### 5.9 Enterprise and Business Services

Potential revenue sources include enterprise subscriptions, organization tools, integrations, API packages, analytics, managed services, and other contracted services.

Commercial terms, service scope, support obligations, and billing conditions must be recorded in the applicable agreement.

### 5.10 Affiliate and Referral Revenue

The platform may receive commissions from approved third-party referral arrangements.

Participant referral payments require attributable qualifying transactions, an applicable agreement, verified funding, and compliance with program rules. Referral systems must not operate as pyramid or Ponzi-style earning structures.

## 6. Participant Earning Models

Participant earnings must be tied to a defined business activity and the applicable commercial agreement or program.

### 6.1 Sellers

Seller payables originate from eligible completed sales. The seller settlement calculation must apply the relevant transaction price, seller-funded discounts, commissions, refunds, contractual deductions, and settlement conditions.

### 6.2 Freelancers

Freelancer payables originate from completed and accepted contractual work. Payment release must follow contract terms, milestone approvals, dispute outcomes, and applicable service fees.

### 6.3 Creators and Contributors

Creator and contributor participation is a cross-module capability, not a standalone business module.

Content modules own content creation, publication, moderation, and lifecycle. The Finance domain owns financial allocation, ledger records, refunds, and payouts.

Creator status, follower count, views, likes, comments, or publication volume do not independently create payable earnings. A monetization program must define its funding source, eligibility, measurement, fraud controls, allocation policy, and settlement rules before activation.

### 6.4 Educators and Publishers

Educators and publishers may earn through eligible paid resources, subscriptions, licensing, and approved funded programs. Each earning must be traceable to its commercial source and applicable terms.

### 6.5 Affiliate Partners

Affiliate earnings must be based on verified qualifying events and the applicable referral agreement. Unqualified clicks, registrations, self-referrals, or duplicate attribution must not automatically create payables.

### 6.6 Sponsored Contributions

Sponsored work requires a valid agreement and an identifiable funded budget. The agreement must define deliverables, acceptance criteria, payment terms, deadlines, cancellation, and dispute handling.

## 7. Commercial Transaction Lifecycle

Every commercial transaction must follow a controlled lifecycle appropriate to its business type.

The system must distinguish the following stages:

1. **Offer or listing:** The product, service, subscription, campaign, or contract is described with applicable terms.
2. **Price and policy resolution:** The system resolves the applicable price, currency, fees, discounts, taxes, and policy versions.
3. **Customer confirmation:** The customer receives and accepts the relevant terms before commitment.
4. **Payment initiation:** A payment request is created with a unique transaction reference.
5. **Payment verification:** The payment status is verified through the trusted provider integration or approved internal process.
6. **Fulfilment or service delivery:** The responsible business module tracks delivery, access, work completion, or service availability.
7. **Eligibility determination:** The system determines which amounts are collected, earned, refundable, reserved, or payable.
8. **Financial posting:** The Finance domain records the appropriate ledger transactions.
9. **Settlement:** Eligible participant and provider obligations are processed under the applicable settlement policy.
10. **Reconciliation:** Internal financial records are matched against provider and settlement records.

Not every transaction uses identical stages. The owning business module must define its workflow while preserving financial controls and traceability.

## 8. Pricing, Fees, and Discounts

Pricing and fee policies must be centrally governed and configurable.

Supported pricing models may include:

- Fixed price.
- Percentage-based fee.
- Tiered pricing.
- Subscription pricing.
- Usage-based pricing.
- Per-transaction fee.
- Contract-specific pricing.
- Promotional pricing.

Every pricing policy must identify its currency, calculation basis, applicable product or service, billing unit, effective period, eligibility conditions, tax handling, refund behavior, and version.

### 8.1 Price Confirmation and Changes

The system must preserve the commercial terms accepted for an existing transaction or contract.

A later price or fee change must not silently rewrite an already confirmed transaction. New policies apply only according to their effective dates and stated transition rules.

### 8.2 Discount Funding

Every discount must identify its funding responsibility, such as platform-funded, seller-funded, partner-funded, or shared-funded.

Discount funding must be reflected in the transaction allocation and financial reporting. A discount is not platform revenue.

### 8.3 Fee Disclosure

Customers and participants must be able to understand applicable fees and deductions before they confirm the relevant transaction or agreement.

No undisclosed fee may be introduced after confirmation except where an applicable law or contract explicitly permits the adjustment and the system records its basis.

## 9. Financial Calculation and Allocation Rules

The platform must use a consistent, policy-driven calculation process while allowing transaction-specific rules.

The Finance domain is responsible for authoritative financial calculations and posting. Business modules provide validated transaction context through approved interfaces.

For each transaction, the system must determine and preserve, as applicable:

- Original price or contract value.
- Discounts and their funding source.
- Customer amount due and amount collected.
- Currency and applicable tax treatment.
- Refunds, reversals, and adjustments.
- Pass-through amounts and third-party obligations.
- Payment-provider and processing costs.
- Commission or service-fee basis.
- Platform-earned amounts.
- Participant payable amounts.
- Reserves, holds, or other contractual obligations.
- Settlement status and reconciliation references.

### 9.1 Calculation Basis

Every fee, commission, royalty, or revenue allocation must reference an explicit calculation basis.

The policy must state which transaction components are included or excluded, how discounts and refunds affect the basis, who bears each fee, and when the amount becomes earned or payable.

### 9.2 Allocation Rules

Each revenue-sharing or participant-payment program must define:

- Revenue source and funding owner.
- Eligible transaction or activity types.
- Participant eligibility conditions.
- Calculation basis and allocation method.
- Applicable deductions and exclusions.
- Caps, floors, or limits where required.
- Effective date and policy version.
- Refund, dispute, and reversal behavior.
- Settlement conditions and approval requirements.

There must be no universal revenue-sharing percentage across all business modules. Different commercial activities require independently defined policies.

### 9.3 Financial Precision and Reconciliation

Financial calculations must use currency-aware decimal arithmetic and a documented rounding policy.

The system must define calculation precision, posting precision, rounding behavior, and treatment of any residual amount. Allocation totals must reconcile to the relevant source transaction under the applicable accounting policy.

Binary floating-point arithmetic must not be used for authoritative monetary calculations.

### 9.4 Idempotency and Duplicate Prevention

Every payment, allocation, refund, adjustment, and payout operation must use stable identifiers and appropriate idempotency controls.

Repeated provider callbacks, retries, or background-job execution must not create duplicate financial postings or settlements.

## 10. Revenue Recognition and Financial Classification

The platform must distinguish commercial activity from accounting outcomes.

The following concepts must remain separate:

- Gross transaction value or marketplace volume.
- Amount invoiced or charged.
- Amount collected.
- Amount held for another party.
- Refundable or reserved amount.
- Participant payable liability.
- Pass-through tax or third-party obligation.
- Platform revenue earned.
- Payment-processing and other expenses.
- Operating result and profit or loss.

The Finance specification must define the accounting treatment and recognition timing for each revenue stream according to the applicable accounting framework and contractual obligations.

The platform must not report total marketplace transaction value, customer funds, or participant balances as platform revenue.

## 11. Payments, Wallet, and Payouts

### 11.1 Payment Collection

Each payment record must preserve a unique internal identifier, source transaction, amount, currency, provider reference, status, timestamps, and reconciliation state.

Payment success must be verified using trusted provider responses or approved settlement evidence. A frontend success message alone is not sufficient evidence of collection.

### 11.2 Wallet and Balance Presentation

The wallet is an interface over authoritative financial records; it is not an independent source of money.

Where applicable, the platform must distinguish available, pending, reserved, processing, settled, and reversed balances.

Displayed balances must be derived from authoritative financial records and must not be independently editable through frontend state or cached data.

### 11.3 Payout Eligibility

Payout eligibility must be determined by documented rules, which may include source transaction validity, fulfilment or work approval, dispute status, verification requirements, applicable holds, minimum thresholds, and valid payout destination.

Thresholds, schedules, currencies, and provider fees remain configurable business decisions until approved.

### 11.4 Payout Processing

Each payout must preserve its request identifier, participant, source payable records, amount, currency, applicable deductions, approval status, provider reference, processing status, and reconciliation result.

Payout processing must be idempotent. Failed or returned payouts must be handled through traceable state transitions and financial adjustments without silently losing participant balances.

## 12. Refunds, Disputes, and Chargebacks

The platform must support controlled workflows for full refunds, partial refunds, cancellations, contract disputes, chargebacks, duplicate payments, failed settlements, and fraud-related reversals.

Each adjustment must reference the original transaction and affected allocations.

Posted ledger entries must not be silently edited or deleted. Corrections must use linked reversals or adjustment transactions.

The applicable business policy must determine eligibility, evidence requirements, approval authority, deadlines, responsibility for fees or losses, participant-balance effects, and customer communication.

## 13. Financial Control and Ledger Ownership

The Finance domain owns authoritative financial records and financial posting rules.

It must provide controlled interfaces for business modules to request payment, allocation, refund, adjustment, and payout operations.

Business modules must not directly write to private ledger tables or independently calculate authoritative participant balances.

The financial system must enforce:

- Double-entry accounting for posted ledger transactions.
- Balanced debit and credit entries.
- Immutable posted records.
- Traceable reversals and adjustments.
- Unique transaction and allocation references.
- Idempotent processing.
- Currency-aware precision and rounding.
- Reconciliation with payment providers and settlement records.
- Auditable financial configuration and administrative actions.

Caches, analytics stores, reports, and wallet displays must not replace the ledger as the source of truth.

## 14. Financial Sustainability and Risk Management

Commercial decisions must account for the full cost and risk of operating each revenue stream.

Relevant cost categories include:

- Payment processing and settlement.
- Infrastructure, hosting, storage, and media delivery.
- Customer support and operational staffing.
- Marketing and customer acquisition.
- Fraud, abuse, disputes, and chargebacks.
- Refunds and service recovery.
- Taxes, licensing, and regulatory obligations.
- Reserves and other contractual liabilities.

Management reporting must distinguish direct variable costs, fixed operating costs, recognized revenue, contribution margin, and operating result.

Each earning, reward, bonus, or revenue-sharing program must have a documented funding source, maximum exposure where appropriate, eligibility rules, fraud controls, settlement conditions, accounting treatment, and termination behavior.

The platform must not create unfunded earning promises or allow one participant's new deposit to be represented as another participant's earned income without a legitimate underlying transaction.

## 15. Advertising and Sponsorship Governance

Advertising and sponsorship products must have documented campaign terms, budgets, measurement rules, billing conditions, and reporting.

The platform must:

- Clearly distinguish paid placements from ordinary content.
- Record campaign funding and payment status.
- Define valid measurement and attribution rules.
- Detect and exclude invalid activity under documented policies.
- Preserve campaign and participant attribution.
- Disclose sponsored content where required.
- Define campaign cancellation, refund, and adjustment behavior.
- Share revenue with participants only under approved, funded programs.

Advertiser payments do not automatically become creator earnings. Any allocation requires a separate program policy.

## 16. Business Administration and Policy Configuration

Authorized administrators may manage approved commercial configuration, including:

- Products and service pricing.
- Subscription plans and entitlements.
- Marketplace commissions.
- Freelance service fees.
- Advertising products and campaign policies.
- Revenue-sharing programs.
- Discounts and promotions.
- Refund and cancellation policies.
- Payout eligibility and settlement schedules.
- Affiliate program terms.
- Tax configuration references.
- Business reporting definitions.

Financial configuration must use validated schemas, permission-based access, audit history, effective dates, and version control.

Sensitive changes may require approval workflows. Retroactive changes must not silently alter historical transactions or posted financial records.

Financial configuration must never execute arbitrary code supplied through database settings.

## 17. Business Metrics and Reporting

The platform must provide clearly defined commercial, operational, and financial metrics.

### 17.1 Commercial Metrics

Potential metrics include transaction volume, marketplace volume, completed orders, contract value, subscription counts, active paying customers, average transaction value, conversion, retention, refunds, and revenue by business stream.

### 17.2 Financial Metrics

Potential metrics include recognized revenue, collected funds, platform commissions, participant payable liabilities, pending settlements, payment costs, refunds, chargebacks, operating expenses, contribution margin, operating result, and reconciliation exceptions.

### 17.3 Participant Metrics

Potential metrics include eligible earnings, pending payables, settled earnings, adjustments, payout success, and settlement time.

Every metric must have a documented definition, source of truth, calculation window, currency treatment, and accountable owner.

Marketplace volume, collected funds, recognized platform revenue, and profit must never be presented as equivalent measures.

## 18. Dependencies and Domain Boundaries

The business model depends on capabilities owned by the relevant platform domains:

- Identity and authorization.
- Organization and account verification.
- Product, service, and module configuration.
- Subscription and entitlement management.
- Marketplace order management.
- Freelance contract and milestone management.
- Advertising and campaign management.
- Content and digital-asset ownership.
- Payment-provider integrations.
- Financial ledger and accounting.
- Wallet and payout management.
- Refund and dispute management.
- Fraud prevention and risk controls.
- Audit, analytics, and reporting.

Business modules own their commercial workflows and transaction context. The Finance domain owns authoritative financial calculation, posting, allocation records, and settlement controls. Cross-domain interactions must use approved interfaces and contracts.

## 19. Open Business Decisions

The following decisions require separate review and approval before the relevant commercial features are launched.

| Area | Decision required |
|---|---|
| Launch market | Operating country, legal entity, and applicable requirements |
| Currency | Supported currencies and settlement rules |
| Payment providers | Collection, refund, and payout providers |
| Subscriptions | Plans, billing periods, pricing, and renewal rules |
| Marketplace | Commission basis, fee payer, and rates |
| Freelance | Client and freelancer fee structure |
| Advertising | Pricing, measurement, and allocation policies |
| Creator programs | Eligibility, funding, measurement, and allocation |
| Digital assets | License types, royalty rules, and refund treatment |
| Payouts | Thresholds, schedules, verification, and provider fees |
| Refunds | Eligibility, deadlines, and responsibility for losses |
| Tax | Applicable collection, reporting, and accounting treatment |
| Affiliate | Qualifying events, attribution, and commission terms |
| Reserves | Risk and operational reserve policies |
| Accounting | Applicable accounting framework and revenue-recognition policies |

No commercial rate, price, threshold, or payout schedule is finalized by this document unless separately approved in its owning policy.

## 20. Implementation Principles

1. Establish the Finance domain's ownership and ledger controls before enabling complex monetization.
2. Keep authoritative financial calculations and postings within the Finance domain.
3. Keep business-specific commercial workflows within their owning modules.
4. Use currency-aware decimal arithmetic and documented rounding policies.
5. Preserve transaction source, allocation, and policy-version references.
6. Make payment, refund, allocation, and payout operations idempotent.
7. Reconcile provider settlements with internal financial records.
8. Separate collected funds, participant liabilities, platform revenue, and expenses.
9. Do not activate an earning program without approved funding and eligibility rules.
10. Test normal, partial, duplicate, failed, refunded, disputed, and reversed workflows.
11. Introduce automation only when its authorization, audit, failure, and recovery behavior is defined.
12. Use measured financial and operational data to review commercial policies.

## 21. Definition of Done

This document is ready to guide detailed specifications when:

- Revenue streams and participant earning models are clearly identified.
- Commercial transaction lifecycles and ownership boundaries are defined.
- Pricing, fee, discount, and allocation policy requirements are explicit.
- Collected funds, liabilities, revenue, and expenses are distinguished.
- Refund, dispute, reversal, and payout controls are documented.
- Financial calculation, precision, idempotency, and reconciliation requirements are established.
- Creator and contributor monetization remains a cross-module capability.
- No unfunded earning commitments are permitted.
- Metrics have clear definitions and authoritative sources.
- Open decisions are assigned to the appropriate specifications.
- Applicable legal, tax, payment, and accounting requirements are reviewed for the launch market.

## 22. Final Business Principle

The platform must create real economic value, generate revenue through legitimate commercial activity, calculate obligations consistently, and maintain a sustainable relationship between revenue, costs, liabilities, and participant earnings.

**Every amount must have a source, every deduction must have a defined basis, every allocation must follow an approved policy, and every financial result must be traceable and reconcilable.**
