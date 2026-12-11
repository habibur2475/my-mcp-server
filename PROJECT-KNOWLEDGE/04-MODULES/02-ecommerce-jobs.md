# 11–12. E-Commerce and Jobs Modules

## 11. E-Commerce

### Core capabilities
- Product listings, categories, brands, search, filters (price, rating, brand, delivery) and sorting.
- Product details: gallery, variants (size/color), stock, description, specifications, reviews/ratings and Q&A.
- Cart, wishlist, checkout (guest and signed-in user), address book and coupons.
- Payment methods are undecided per the counsel-approved launch market and merchant/provider onboarding. Do not promise or enable any named payment rail until eligibility, settlement/payout, fees, refunds and compliance are verified. Never store card PAN/CVV in the platform database.
- Order tracking, PDF invoice, returns/refunds and notifications.

### Advanced capabilities
- Multi-vendor marketplace: seller onboarding (KYC), store page, product/inventory management, bulk upload, commission rules and payout schedule.
- Order state machine: Pending → Paid → Processing → Shipped → Delivered → Completed, with Cancelled/Returned/Refunded branches. Every transition has an event and audit record.
- Inventory reservation: conditional atomic stock reservation in the checkout transaction, with idempotency and oversell protection.
- Multi-store checkout creates per-store orders; do not assume a single cross-vendor settlement transaction.
- Payment provider integration remains behind PaymentPort. Provider selection depends on launch-country eligibility, merchant entity, payout coverage, fees and local compliance.

## 12. Jobs and Freelance Marketplace

The Jobs module combines job discovery and application workflows with freelance/gig services and milestone-based work. The source page catalog includes separate job-seeker, employer/recruiter, freelancer/client and staff experiences.

### Main capabilities
- Company and employer profiles; job listings; search, filters and saved jobs.
- Candidate profiles, resumes, skills, applications and application status tracking.
- Interview scheduling and communication.
- Freelance gigs/services, client orders/contracts and milestone-based delivery.
- Escrow-backed payment flow, delivery review, revisions, completion and dispute handling.
- Employer plans, job-post credits, featured/boosted listings and recruiter/ATS seats.
- Platform fees and payout rules are configurable through the Fee Engine; percentages in the source are starting assumptions, not fixed rates.
- KYC/KYB, tax and payout availability depend on the verified launch market and provider coverage.

### Data and integration principles
- Company/applicant access paths remain in PostgreSQL initially; PostgreSQL full-text search is v1.
- Add a rebuildable OpenSearch projection only if measured geo/relevance/search SLOs are not met and an ADR approves it.
- Wallet is the financial authority. Job/gig escrow and milestone releases must reconcile to immutable double-entry ledger postings.
- Use idempotency keys for applications, contracts, orders, payment intents and payout operations.
- Permissions follow module:resource:action; events follow entity.verb. Exact API/page contracts belong in the module implementation and Page Catalog.
