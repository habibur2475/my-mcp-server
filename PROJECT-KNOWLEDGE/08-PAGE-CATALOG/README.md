# 36. Page Catalog — Index and Access Rules

This folder contains the English row-by-row page catalog derived from Section 36 of the source documentation. Existing page IDs TP001–TP466 are preserved. Section 37.4 adds TP467–TP483; do not reuse or renumber any existing ID.

## Translation files

| File | Coverage |
|---|---|
| [00 — Public, Authentication, Onboarding and Social Supplement](00-public-auth-onboarding-social-gaps.md) | TP001–TP005, TP018–TP041, TP091–TP094; also catalog-wide conventions |
| [01 — Core Platform, Social and Quiz](01-core-social-quiz.md) | TP006–TP090 and TP095–TP146 |
| [02 — Quiz and Forum](02-quiz-forum-tools-ads-affiliate.md) | TP147–TP191 |
| [03 — Blog and Shop](03-blog-and-shop.md) | TP192–TP285 |
| [04 — Jobs, Stock Media and Tools](04-jobs-stock-tools.md) | TP286–TP396 |
| [05 — Ads, Affiliate, Support and Platform Admin](05-ads-affiliate-support-admin.md) | TP397–TP466 |

## 36.0 How to read the catalog

Platform-wide pages come first: public/guest, authentication, onboarding, common user/account, Balance Hub, Affiliate, Support and staff/admin pages. Module pages are grouped by access class:
1. Guest / Public
2. Signed-in User
3. Creator / Seller / Provider (role-gated)
4. Admin / Moderator

Each row specifies a Page ID, page name, route, required content / behavior and design guidance.

## Access definitions

| Access class | Meaning |
|---|---|
| Guest | Available without sign-in; indexable for SEO with metadata, canonical URL and structured data |
| User | Sign-in required; noindex |
| Role | Requires a specific IAM role (Section 29); otherwise route to the relevant application page |
| Staff | Moderator / Support / Finance / Admin; separate Admin domain and mandatory MFA |

## Common elements and states

- **Structure:** TopBar + Tab Bar (bottom navigation on mobile), breadcrumbs on deep pages, footer on public pages.
- **Universal:** Language / theme switch, offline banner, guest consent banner and Report action on content.
- **Accessibility:** Visible focus ring, keyboard navigation, tap targets of at least 44px and alt text.
- **Security:** Step-up authentication for sensitive actions, CSRF protection and page-level permission checks.
- **Dashboard navigation:** Sidebars are collapsible; collapsed state shows icons, and hover expands the sidebar.
- **Minimum state coverage:** Idle / loading skeleton, empty / no-results, stale / refreshing, field validation, saving / queued / processing, success / receipt, retryable / terminal error, offline / partial failure, expired session / step-up / 401, forbidden / 403, not found / 404, conflict / 409, rate limited / 429, unavailable / 503, locked / suspended, expired / cancelled / refunded, and quarantined uploads. Page-family coverage is specified in §37.4.

## Source and completeness notes

- The source describes module-specific Guest/Public, User, Creator/Seller/Provider and Admin/Moderator pages for Social/Messenger, Quiz, Forum, Blog, Shop, Jobs/Gigs, Stock Media, Tools and Ads.
- Section 37.4 adds TP467–TP483 for sessions/devices, organizations, conditional HRMS/LMS, Developer Platform and Launch Readiness.
- A row-level audit of the six translation files found 466 unique page IDs covering TP001–TP466, with no missing or duplicate IDs. This verifies catalog ID coverage only; it does not independently validate implementation, route availability, or legal / operational readiness.
