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
- Inventory reservation: conditional atomic stock reservation in the checkout transaction, with an expiry/state record, safe release/expiry retries, idempotency and oversell protection. A Redis lock is not the source of truth.
- Escrow payment (release to the seller after delivery confirmation) and a dispute center.
- Shipping aggregator integration candidates (Shippo, EasyPost or ShipEngine) plus a regional courier adapter; delivery-fee and duties/tax calculators. These are options, not selected providers.
- Flash sales, bundles, pre-orders, subscriptions, loyalty points and referrals.
- Personalized recommendations, recently viewed products and price-drop alerts.
- Verified-buyer reviews and fake-review detection; seller analytics, admin fraud detection, multi-currency/tax support and Product structured data for SEO.
- Live commerce and social sharing as later integrations with Social.
- Multi-store checkout creates per-store orders; do not assume a single cross-vendor settlement transaction.
- Payment provider integration remains behind PaymentPort. Provider selection depends on launch-country eligibility, merchant entity, payout coverage, fees and local compliance.

## 12. Jobs and Freelance Marketplace

Jobs and Freelancing are **two distinct user-facing modules** in the platform navigation. They may share the Phase 0/1 Jobs bounded context and PostgreSQL `jobs.*` schema; a separate microservice or database schema is not implied.

- **Jobs** owns job discovery, applications, employer/recruiter workflows and hiring pipelines.
- **Freelancing** owns service/gig discovery, freelancer profiles, client orders, seller service management, contracts, milestones, delivery/revisions and disputes.

The original Documentation v4.0 Page Catalog grouped Gigs under Jobs & Gigs. The standalone Freelancing page family is a user-directed product addition, recorded separately in `08-PAGE-CATALOG/07-freelancing.md`. Original TP293JOB08–TP295JOB10 and TP307JOB22 remain unchanged for source traceability.

### Main capabilities
- Company and employer profiles; job listings; search, filters and saved jobs.
- Candidate profiles, resumes, skills, applications and application status tracking.
- Application pipeline: Applied → Screening → Interview → Offer → Hired/Rejected.
- Interview scheduling (calendar sync/video link) and in-app communication.
- Freelance gigs/services, client orders/contracts and milestone-based delivery.
- Escrow-backed payment flow, delivery review, revisions, completion and dispute handling.
- Job alerts, company reviews, salary insights and resume builder (templates/PDF).
- Employer branding, sponsored/featured jobs, subscription plans and ATS export.
- Fake-job/scam detection and verified-company badges.
- Platform fees and payout rules are configurable through the Fee Engine; percentages in the source are starting assumptions, not fixed rates.
- KYC/KYB, tax and payout availability depend on the verified launch market and provider coverage.

### Data and integration principles
- Company/applicant access paths remain in PostgreSQL initially; PostgreSQL full-text search is v1.
- Add a rebuildable OpenSearch projection only if measured geo/relevance/search SLOs are not met and an ADR approves it.
- Wallet is the financial authority. Job/gig escrow and milestone releases must reconcile to immutable double-entry ledger postings.
- Use idempotency keys for applications, contracts, orders, payment intents and payout operations.
- Permissions follow module:resource:action; events follow entity.verb. Exact API/page contracts belong in the module implementation and Page Catalog.
