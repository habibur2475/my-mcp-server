# 11–12. E-Commerce and Jobs Modules

## 11. E-Commerce

### Core capabilities
- Product listings, categories, brands, search, filters (price, rating, brand, delivery) and sorting.
- Product details: gallery, variants (size/color), stock, description, specifications, reviews/ratings and Q&A.
- Cart, wishlist, checkout (guest and signed-in user), address book and coupons.
- Payment methods are undecided per the counsel-approved launch market and merchant/provider onboarding. Do not promise or enable Card, Apple/Google Pay, PayPal, bKash, UPI, PIX, COD or Wallet rails until eligibility, settlement/payout, fees, refunds and compliance are verified. Never store card PAN/CVV in the platform database.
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

## 12. Jobs and Gig Marketplace

Jobs is the single top-level module for employment listings and the gig/service marketplace. Gig discovery, provider profiles, orders, delivery, contracts, milestones and disputes remain inside the Jobs module and its `jobs.*` bounded context. There is no separate Freelancing module, module tab, manifest or service.

### Employment workflow
- Job seekers discover vacancies, maintain their job profiles/resumes, apply and track applications.
- AI Matching is a later, opt-in feature. Start with explainable rules/search. Resume parsing or match scoring requires privacy/consent, bias evaluation, user-visible correction and measurable benefit. A Python/FastAPI worker requires a model/service ADR and approved data handling.
- Employers/recruiters manage company profiles, job postings, applicant pipelines, interviews, offers and hiring analytics through approved company-scoped memberships and permissions.

### Gig marketplace workflow
- **Buyer:** an authenticated member who orders a gig/service. Buyer is the customer side of an order/contract, not a standalone global role.
- **Freelancer:** the service provider/seller. Freelancer is a capability role granted through the approved profile and skill-verification workflow; seller actions are restricted to the provider's own gigs and contracts.
- Public discovery and provider profiles are represented by the source Page Catalog entries Gigs Home (TP293JOB08), Gig Detail (TP294JOB09) and Talent Profile (TP295JOB10).
- Buyer order history and delivery/revision/review workflow are represented by Gig Orders (TP307JOB22).
- Gig Studio (TP321JOB36) is the seller workspace for creating/managing gigs and handling seller-side orders.
- Gigs Moderation and Gig Disputes (TP331JOB46 and TP332JOB47) provide the staff review and dispute/mediation surfaces.
- The source-defined `jobs.gigs`, `jobs.contracts` and `jobs.milestones` remain in the Jobs bounded context. Do not create separate module navigation, schema or microservice for Freelancing.
- Exact buyer/seller action permissions, contract/milestone transition rules and any additional page requirements remain OPEN until approved in Sections 29 and 37.4.

### Main capabilities
- Company and employer profiles; job listings; search, filters and saved jobs.
- Candidate profiles, resumes, skills, applications and application status tracking.
- Application pipeline: Applied → Screening → Interview → Offer → Hired/Rejected.
- Interview scheduling (calendar sync/video link) and in-app communication.
- Gig discovery, provider profiles, buyer orders, seller gig management, delivery/revisions, contracts and milestone-based completion.
- Escrow-backed payment flow, delivery review, revisions, completion and dispute handling, subject to legal/provider/Finance gates.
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
