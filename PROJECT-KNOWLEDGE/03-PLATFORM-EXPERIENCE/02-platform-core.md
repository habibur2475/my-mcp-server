# 07. Platform Core (Shared Across All Modules)

Build these capabilities once and make them available to every module.

1. **Identity:** Use Google Cloud Identity Platform for managed email/phone/social sign-in, provider-supported MFA, and account recovery. The application owns profiles, roles, permissions, and account linking. Verify passkey/device-session support with the selected provider before launch. Do not store password hashes or refresh tokens in the application database.
2. **RBAC + ABAC:** Use layered roles (Base, Capability, Resource-scoped, Entitlement, Staff — Section 29) plus permissions. Check resource ownership for every resource operation.
3. **Unified Profile:** One profile represents a person's identity across modules, including Social Bio, Seller Store, Job Resume, Contributor Portfolio, and Quiz Badge.
4. **Wallet and Ledger:** Double-entry ledger, top-up, withdrawal, escrow (for e-commerce and job payments), and transaction history.
5. **Notification Hub:** In-app, push, email, and SMS notifications; user-level preferences, digest, and quiet hours.
6. **Global Search:** Search across all modules—People, Posts, Products, Jobs, Stock, and Tools—with autocomplete, typo tolerance, Bengali + English support, and recent/trending results.
7. **Media Service:** Upload through presigned URLs, image resize/WebP/AVIF, video transcoding (HLS), virus scanning, and CDN.
8. **Moderation Engine:** AI spam/NSFW/hate detection (Python), report queue, appeals, and audit log.
9. **Platform controls:** Feature flags and A/B tests, audit log, rate limits, webhooks, public API + API keys, and analytics events.
10. **Admin Panel:** User/content/order/payout/report management, dashboard, and system health.
11. **Subscription and Entitlements:** Centralized plans, trials, coupons, seats, feature limits, and access checks across all modules (Sections 27–28).
12. **Fee Engine and Payout:** Commission, royalty, Writer Pool distribution, KYC, tax forms, and payout schedule (Section 28).
13. **Ads Platform:** Ad decisioning, native placements, and Ads Manager (Section 32).
14. **Module Registry and Config Center:** Manifest, navigation, feature flags, and ad-placement configuration (Sections 25 and 30).
15. **Content Platform Services:** Rich-text editor, embeds, comments, and reactions engine shared by Social, Forum, and Blog.
16. **Unified Inbox, Reviews/Reputation, and KYC Port:** See Section 33.
