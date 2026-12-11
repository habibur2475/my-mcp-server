# 27–28. Revenue Model, Freemium and Economy System

> All prices, percentages, thresholds and time periods in this section are starting assumptions from the source. They must be validated after launch and remain configurable through the Fee Engine. They are not approved commercial, legal or accounting terms.

## 27. Revenue Model and Freemium/Subscription

### 27.1 Revenue sources

| Revenue source | Module(s) | Model described in the source |
|---|---|---|
| Platform Plus/Pro subscription | All | Monthly/annual; ad-free, higher limits, badge and priority support |
| Stock Media subscription/credits | Stock | Free daily limit; Pro monthly downloads/credits; Team/Enterprise seats; pay-per-asset |
| Marketplace commission | Shop | Starting assumption 5–15% per order by category, plus pass-through payment fee |
| Contributor revenue share | Stock | Starting royalty assumption 30–50% by contributor level; remainder to platform |
| Freelance/Gig fee | Jobs | Starting tiered freelancer fee 20% → 10% → 5%, plus client payment fee |
| Employer plans/promoted jobs | Jobs | Job-post credits, featured/boosted listings and ATS/recruiter seats |
| Ads / self-serve Ads Manager | Social, Shop, Jobs, Stock, Forum | Promoted posts, sponsored products (CPC), sponsored assets/jobs/quizzes; ad-free for Pro |
| Paid Quiz/Tournament fee | Quiz | Starting 10–20% of entry fee; sponsored quiz, certificate/proctored exam fee |
| Creator subscriptions/tips | Social, Forum, Quiz | Starting 10–15% commission on paid creator groups/content |
| Tools Pro/API | Tools, Stock | Free daily limit; Pro unlimited/batch/no watermark; usage-based API billing |
| AI credits | Stock, Tools, Jobs | Credit-based AI generation, resume parsing and background removal |
| Wallet fees | Wallet | Instant payout fee and currency-conversion margin |
| Affiliate/referral | Shop, Stock | External partners and user referrals |
| Enterprise/white-label | Quiz, Jobs, Stock | Training portal, private marketplace, SSO and SLA |
| Writer Membership Pool | Blog | Starting ~50% of Plus/Pro membership revenue allocated to writers by reading; remainder to platform |
| Author subscriptions/paywall/tips | Blog | Writer-priced subscriptions/articles/tips; starting ~10% platform fee plus payment fee |
| Article ad revenue share | Blog | Starting ~50% of in-article native ad revenue to Partner writers |
| Sponsored Post Marketplace | Blog | Brand-writer escrow contract; starting 10–15% platform fee |

### 27.2 Freemium ladder (source assumptions)

| Plan | Starting price | Included |
|---|---:|---|
| Free | $0 | Basic use across modules; Stock 2–3 free downloads/day; ads; limited AI/Tools |
| Plus | $4.99/month | Ad-free, larger upload/storage limits, more Tools, basic Creator Analytics |
| Pro | $14.99/month | Stock monthly downloads/credits, unlimited Tools, Seller/Contributor commission discounts, AI credits |
| Team/Business | $29/seat/month | Shared Library, Team Billing, SSO, Admin Controls and Priority Support |

Conversion strategy: upgrade at value moments (limit reached, premium asset, batch tool); 7–14 day trial; 17–20% annual discount; dunning retries for failed payment; pause and cancel-save offers. All are assumptions requiring validation and approval.

## 28. Economy System — Wallet, Credits, Fees and Payouts

### 28.1 Balance types

| Type | Meaning | Withdrawable? |
|---|---|---|
| Cash | Earnings and top-ups | Yes, through payout |
| Credits | Platform currency for AI, downloads, boosts and tools | No; spend only |
| Pending/Clearing | Funds subject to refund/chargeback window | Cash after approved hold release |
| Escrow | Funds held during an order/gig | Released after delivery/milestone approval |
| XP/Points | Non-monetary gamification | No; only limited conversion to credits if configured |

The UI must not add cash and promotional units into one misleading total. The source's later Balance Hub design shows four distinct balances: Promotional Credits, Service Balance, Earnings Payable and Cash Reward.

### 28.2 Fee Engine
Fee Rule = Module × Category × Seller/Contributor Level × Plan × Country. Admin configures rules; rates must not be hard-coded. Each transaction records Fee, Tax and Net as separate ledger lines.

### 28.3 Payout
Use only a launch-market-verified provider/local payout rail. KYC/KYB, tax forms (W-8/W-9 or equivalent), minimum threshold, weekly/monthly schedule and hold period are subject to approval. A seven-day hold for new sellers is only an example from the source, not an approved default. Reserves may be applied for chargeback risk under approved policy.

### 28.4 Anti-abuse and risk
Use server-side rules, idempotency, velocity/fraud signals, duplicate/refund review and maker-checker for sensitive payout approvals. Thresholds, retention and any risk model are TBD with evidence, privacy review and owner approval. A Python model requires an ADR. Never auto-claw back funds without a reviewed policy.

### 28.5 Incentives and finance operations
Incentive examples: Referral Credit, Creator Fund bonuses, Streak Rewards and level-based fee discounts; all require budget caps.

Finance operations include daily Gateway ↔ Ledger reconciliation, subscription revenue recognition, invoices/receipts, VAT/GST, audit trail and financial reports.

Metrics listed by the source include MRR/ARR, ARPU, Free-to-Paid conversion, churn, LTV/CAC, GMV, take rate, contributor earnings, payout latency, refunds and chargebacks.

## Financial authority

The double-entry immutable ledger is the accounting source of truth. Balance projections, creator earnings snapshots and analytics are not financial authority. Correct posted entries through linked reversals/adjustments, never by editing or deleting posted ledger rows. Real-money wallet/top-up/payout/escrow remains disabled until market, provider, Finance and Legal gates are signed.
